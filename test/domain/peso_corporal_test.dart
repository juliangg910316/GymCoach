import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/registro_peso.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/peso_corporal.dart';

void main() {
  // Ejemplo de la spec: hoy, jueves 22 de enero de 2026; objetivo 75 kg.
  final hoy = DateTime(2026, 1, 22);
  DateTime ene(int d) => DateTime(2026, 1, d);
  final registros = [
    RegistroPeso(dia: DateTime(2025, 12, 20), pesoKg: 81),
    RegistroPeso(dia: ene(1), pesoKg: 80),
    RegistroPeso(dia: ene(8), pesoKg: 79.4),
    RegistroPeso(dia: ene(15), pesoKg: 79),
    RegistroPeso(dia: ene(20), pesoKg: 78.6),
    RegistroPeso(dia: ene(22), pesoKg: 78.2),
  ];

  group('validarPeso', () {
    double? kg(String texto, [UnidadPeso unidad = UnidadPeso.kg]) =>
        switch (validarPeso(texto, unidad)) {
          PesoValido(:final pesoKg) => pesoKg,
          PesoNoValido() => null,
        };

    test('válidos en kg, con coma o punto y en los límites', () {
      expect(kg('78,2'), 78.2);
      expect(kg(' 78.2 '), 78.2);
      expect(kg('20'), 20);
      expect(kg('300'), 300);
    });

    test('no válidos', () {
      for (final texto in ['19,9', '300,1', '0', '-5', '', 'abc', '78,25']) {
        expect(kg(texto), isNull, reason: texto);
      }
    });

    test('en lb: se convierte a kg con 2 decimales y límites en lb', () {
      expect(kg('165', UnidadPeso.lb), 74.84);
      expect(kg('44', UnidadPeso.lb), isNull);
      expect(kg('44,1', UnidadPeso.lb), isNotNull);
      expect(kg('661,4', UnidadPeso.lb), isNotNull);
      expect(kg('661,5', UnidadPeso.lb), isNull);
    });

    test('el error trae los límites en la unidad', () {
      expect(limitesPeso(UnidadPeso.kg), (min: 20.0, max: 300.0));
      expect(limitesPeso(UnidadPeso.lb), (min: 44.1, max: 661.4));
      expect(
        validarPeso('0', UnidadPeso.lb),
        const PesoNoValido(min: 44.1, max: 661.4),
      );
    });
  });

  group('resumen', () {
    test('peso actual: el más reciente', () {
      expect(pesoActual(registros), registros.last);
      expect(pesoActual(const []), isNull);
    });

    test('cambios a 7 y 30 días desde la fecha del peso actual', () {
      expect(cambioEnDias(registros, 7), closeTo(-0.8, 1e-9));
      expect(cambioEnDias(registros, 30), closeTo(-2.8, 1e-9));
      expect(cambioEnDias(registros.sublist(5), 7), isNull);
      expect(cambioEnDias(const [], 7), isNull);
      // Sin ningún registro a 30 días o más.
      expect(cambioEnDias(registros.sublist(1), 30), isNull);
    });

    test('distancia al objetivo, en la unidad mostrada', () {
      expect(distanciaAlObjetivo(78.2, 75, UnidadPeso.kg), (
        distancia: 3.2,
        alcanzado: false,
      ));
      expect(distanciaAlObjetivo(75.04, 75, UnidadPeso.kg), (
        distancia: 0.0,
        alcanzado: true,
      ));
      expect(distanciaAlObjetivo(70, 75, UnidadPeso.kg).distancia, 5);
      expect(distanciaAlObjetivo(78.2, 75, UnidadPeso.lb).distancia, 7.1);
    });
  });

  group('periodos y lista', () {
    test('30 días: 5 registros; 90 días y todo: 6', () {
      expect(
        registrosDelPeriodo(registros, PeriodoGrafica.dias30, hoy: hoy),
        registros.sublist(1),
      );
      expect(
        registrosDelPeriodo(registros, PeriodoGrafica.dias90, hoy: hoy),
        registros,
      );
      expect(
        registrosDelPeriodo(registros, PeriodoGrafica.todo, hoy: hoy),
        registros,
      );
      // El primer día del periodo de 30 es el 24 de diciembre.
      final limite = [RegistroPeso(dia: DateTime(2025, 12, 24), pesoKg: 80)];
      expect(
        registrosDelPeriodo(limite, PeriodoGrafica.dias30, hoy: hoy),
        limite,
      );
      expect(
        registrosDelPeriodo(
          [RegistroPeso(dia: DateTime(2025, 12, 23), pesoKg: 80)],
          PeriodoGrafica.dias30,
          hoy: hoy,
        ),
        isEmpty,
      );
    });

    test('lista del más reciente al más antiguo con la diferencia', () {
      final lista = conDiferencias(registros);
      expect(lista.map((e) => e.registro.dia), [
        ene(22),
        ene(20),
        ene(15),
        ene(8),
        ene(1),
        DateTime(2025, 12, 20),
      ]);
      final diferencias = lista.map((e) => e.diferenciaKg).toList();
      for (final (i, esperado) in [-0.4, -0.4, -0.4, -0.6, -1.0].indexed) {
        expect(diferencias[i], closeTo(esperado, 1e-9));
      }
      expect(diferencias.last, isNull);
    });

    test('hayRegistroEn, salvo el que se está editando', () {
      expect(hayRegistroEn(registros, ene(15)), isTrue);
      expect(hayRegistroEn(registros, ene(16)), isFalse);
      expect(hayRegistroEn(registros, ene(15), excepto: ene(15)), isFalse);
      expect(hayRegistroEn(registros, ene(15), excepto: ene(20)), isTrue);
    });
  });
}
