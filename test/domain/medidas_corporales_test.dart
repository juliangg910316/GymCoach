import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/medidas_corporales.dart';
import 'package:gym_coach/domain/models/medida.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/models/zona_medida.dart';
import 'package:gym_coach/domain/periodo_grafica.dart';

void main() {
  // Ejemplo de la spec: hoy, jueves 22 de enero de 2026. Medidas en cm.
  final hoy = DateTime(2026, 1, 22);
  DateTime ene(int d) => DateTime(2026, 1, d);
  Medida m(ZonaMedida zona, int d, double cm) =>
      Medida(zona: zona, dia: ene(d), valorCm: cm);
  final medidas = [
    m(ZonaMedida.cintura, 5, 86),
    m(ZonaMedida.pecho, 5, 100),
    m(ZonaMedida.cintura, 19, 85.2),
    m(ZonaMedida.brazoDerecho, 22, 36.5),
    m(ZonaMedida.cintura, 22, 84.5),
    m(ZonaMedida.pecho, 22, 101),
  ];

  test('las zonas van en el orden de la spec', () {
    expect(ZonaMedida.values, hasLength(11));
    expect(ZonaMedida.values.first, ZonaMedida.cuello);
    expect(ZonaMedida.values.last, ZonaMedida.gemelo);
    expect(
      ZonaMedida.values.indexOf(ZonaMedida.pecho),
      lessThan(ZonaMedida.values.indexOf(ZonaMedida.cintura)),
    );
  });

  group('validarMedida', () {
    double? cm(String texto, [UnidadMedida unidad = UnidadMedida.cm]) =>
        switch (validarMedida(texto, unidad)) {
          MedidaValida(:final valorCm) => valorCm,
          MedidaNoValida() => null,
        };

    test('válidas en cm, con coma o punto y en los límites', () {
      expect(cm('84,5'), 84.5);
      expect(cm(' 84.5 '), 84.5);
      expect(cm('5'), 5);
      expect(cm('300'), 300);
    });

    test('no válidas', () {
      for (final texto in ['4,9', '300,1', '0', '-5', '', 'abc', '84,55']) {
        expect(cm(texto), isNull, reason: texto);
      }
    });

    test('en in: se convierte a cm con 2 decimales y límites en in', () {
      expect(cm('33', UnidadMedida.inch), 83.82);
      expect(cm('1,9', UnidadMedida.inch), isNull);
      expect(cm('2', UnidadMedida.inch), isNotNull);
      expect(cm('118,1', UnidadMedida.inch), isNotNull);
      expect(cm('118,2', UnidadMedida.inch), isNull);
      expect(limitesMedida(UnidadMedida.cm), (min: 5.0, max: 300.0));
      expect(limitesMedida(UnidadMedida.inch), (min: 2.0, max: 118.1));
      expect(
        validarMedida('0', UnidadMedida.inch),
        const MedidaNoValida(min: 2, max: 118.1),
      );
    });
  });

  group('validarSesion', () {
    test('todo vacío: ninguna escrita', () {
      expect(
        validarSesion({ZonaMedida.cuello: '', ZonaMedida.pecho: '  '}, .cm),
        const SesionVacia(),
      );
    });

    test('los vacíos se ignoran y los escritos se convierten', () {
      expect(
        validarSesion({
          ZonaMedida.cuello: '38',
          ZonaMedida.pecho: '',
          ZonaMedida.cintura: '84',
        }, .cm),
        const SesionValida(
          valoresCm: {ZonaMedida.cuello: 38, ZonaMedida.cintura: 84},
        ),
      );
    });

    test('un error entre varios válidos: errores por zona', () {
      expect(
        validarSesion({
          ZonaMedida.cuello: '38',
          ZonaMedida.cintura: '400',
        }, .cm),
        const SesionConErrores(
          errores: {ZonaMedida.cintura: MedidaNoValida(min: 5, max: 300)},
        ),
      );
    });
  });

  group('resumen por zona', () {
    test('en el orden de las zonas, con los cambios del ejemplo', () {
      final resumen = resumenPorZona(medidas);
      expect(
        [for (final r in resumen) r.zona],
        [ZonaMedida.pecho, ZonaMedida.cintura, ZonaMedida.brazoDerecho],
      );
      final [pecho, cintura, brazo] = resumen;
      expect(pecho.ultima.valorCm, 101);
      expect(pecho.cambioAnteriorCm, closeTo(1, 1e-9));
      // La primera es también la anterior: no se repite.
      expect(pecho.cambioPrimeraCm, isNull);
      expect(pecho.diaPrimera, isNull);
      expect(cintura.ultima, m(ZonaMedida.cintura, 22, 84.5));
      expect(cintura.cambioAnteriorCm, closeTo(-0.7, 1e-9));
      expect(cintura.cambioPrimeraCm, closeTo(-1.5, 1e-9));
      expect(cintura.diaPrimera, ene(5));
      expect(brazo.cambioAnteriorCm, isNull);
      expect(brazo.cambioPrimeraCm, isNull);
      expect(resumenPorZona(const []), isEmpty);
    });
  });

  group('historial', () {
    test('de la más reciente a la más antigua, con la diferencia', () {
      final cintura = [
        for (final x in medidas)
          if (x.zona == ZonaMedida.cintura) x,
      ];
      final historial = historialDeZona(cintura);
      expect(
        [for (final h in historial) h.medida.dia],
        [ene(22), ene(19), ene(5)],
      );
      expect(historial[0].diferenciaCm, closeTo(-0.7, 1e-9));
      expect(historial[1].diferenciaCm, closeTo(-0.8, 1e-9));
      expect(historial[2].diferenciaCm, isNull);
    });

    test('30 días incluye las 3 medidas de Cintura', () {
      final cintura = [
        for (final x in medidas)
          if (x.zona == ZonaMedida.cintura) x,
      ];
      expect(
        enPeriodo(cintura, (x) => x.dia, PeriodoGrafica.dias30, hoy: hoy),
        cintura,
      );
    });
  });

  group('zonasOcupadas', () {
    test('sesión del 22 ene con Cintura y Cuello: solo Cintura', () {
      expect(
        zonasOcupadas(medidas, ene(22), [
          ZonaMedida.cintura,
          ZonaMedida.cuello,
        ]),
        [ZonaMedida.cintura],
      );
      expect(zonasOcupadas(medidas, ene(21), [ZonaMedida.cintura]), isEmpty);
    });

    test('al editar, su propio día no cuenta', () {
      expect(
        zonasOcupadas(medidas, ene(22), [ZonaMedida.cintura], excepto: ene(22)),
        isEmpty,
      );
      expect(
        zonasOcupadas(medidas, ene(19), [ZonaMedida.cintura], excepto: ene(22)),
        [ZonaMedida.cintura],
      );
    });
  });
}
