import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/asistencia.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';

void main() {
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  DiaRutina dia(int semana, int diaSemana) => DiaRutina(
    semana: semana,
    diaSemana: diaSemana,
    ejercicios: const [
      EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
    ],
  );

  // Ejemplo de la spec: semanal, lunes, miércoles y viernes, desde el
  // lunes 5 de enero de 2026; hoy, jueves 22 de enero.
  final rutina = Rutina(
    id: 1,
    nombre: 'LXV',
    tipo: TipoRutina.semanal,
    fechaInicio: DateTime(2026, 1, 5),
    dias: [dia(1, 1), dia(1, 3), dia(1, 5)],
  );
  final hoy = DateTime(2026, 1, 22);
  DateTime ene(int d) => DateTime(2026, 1, d);
  // Todos los previstos menos el miércoles 14, y el sábado 17 (extra).
  final entrenados = {
    for (final d in [5, 7, 9, 12, 16, 17, 19, 21]) ene(d),
  };

  EstadoDia estado(
    DateTime d, {
    Rutina? conRutina,
    Set<DateTime>? hechos,
    DateTime? enHoy,
  }) => estadoDia(
    d,
    rutina: conRutina ?? rutina,
    entrenados: hechos ?? entrenados,
    hoy: enHoy ?? hoy,
  );

  group('estadoDia', () {
    test('ejemplo de la spec', () {
      expect(estado(ene(5)), EstadoDia.entrenado);
      expect(estado(ene(14)), EstadoDia.falta);
      expect(estado(ene(17)), EstadoDia.extra);
      expect(estado(ene(18)), EstadoDia.ninguno);
      expect(estado(ene(22)), EstadoDia.ninguno);
      expect(estado(ene(23)), EstadoDia.previsto);
      expect(estado(ene(26)), EstadoDia.previsto);
      expect(estado(ene(24)), EstadoDia.ninguno);
    });

    test('hoy previsto y sin entrenar es pendiente, no falta', () {
      expect(
        estado(ene(21), hechos: {ene(5)}, enHoy: ene(21)),
        EstadoDia.pendiente,
      );
      expect(estado(ene(21), enHoy: ene(21)), EstadoDia.entrenado);
    });

    test('antes del inicio de la rutina, lo entrenado es extra', () {
      expect(estado(ene(3), hechos: {ene(3)}), EstadoDia.extra);
      expect(estado(DateTime(2025, 12, 29)), EstadoDia.ninguno);
    });

    test('sin rutina, todo lo entrenado es extra y no hay faltas', () {
      expect(
        estadoDia(ene(5), rutina: null, entrenados: entrenados, hoy: hoy),
        EstadoDia.extra,
      );
      expect(
        estadoDia(ene(14), rutina: null, entrenados: entrenados, hoy: hoy),
        EstadoDia.ninguno,
      );
    });

    test('rutina que aún no ha empezado: solo previstos futuros', () {
      final futura = rutina.copyWith(fechaInicio: DateTime(2026, 1, 26));
      expect(estado(ene(21), conRutina: futura), EstadoDia.extra);
      expect(estado(ene(14), conRutina: futura), EstadoDia.ninguno);
      expect(estado(ene(26), conRutina: futura), EstadoDia.previsto);
    });

    test('mensual: la semana de descarga tiene menos días previstos', () {
      // Desde el 29 de diciembre: del 19 al 25 de enero es la semana 4,
      // que solo tiene el lunes.
      final mensual = Rutina(
        id: 2,
        nombre: 'Mensual',
        tipo: TipoRutina.mensual,
        fechaInicio: DateTime(2025, 12, 29),
        dias: [
          for (final s in [1, 2, 3]) ...[dia(s, 1), dia(s, 3), dia(s, 5)],
          dia(4, 1),
        ],
      );
      expect(estado(ene(14), conRutina: mensual), EstadoDia.falta);
      expect(estado(ene(19), conRutina: mensual), EstadoDia.entrenado);
      expect(estado(ene(21), conRutina: mensual), EstadoDia.extra);
    });
  });

  group('adherencia', () {
    test('porcentaje redondeado; sin previstos → null', () {
      expect(const Adherencia(previstos: 8, entrenados: 7).porcentaje, 88);
      expect(const Adherencia(previstos: 7, entrenados: 6).porcentaje, 86);
      expect(const Adherencia(previstos: 2, entrenados: 1).porcentaje, 50);
      expect(const Adherencia(previstos: 0, entrenados: 0).porcentaje, isNull);
    });

    test('resumen de enero: 7 de 8, 1 falta, 1 extra', () {
      final resumen = resumenMes(
        ene(1),
        rutina: rutina,
        entrenados: entrenados,
        hoy: hoy,
      );
      expect(resumen.adherencia, const Adherencia(previstos: 8, entrenados: 7));
      expect(resumen.adherencia.porcentaje, 88);
      expect(resumen.faltas, 1);
      expect(resumen.extras, 1);
    });

    test('hoy pendiente no cuenta: 6 de 7 → 86', () {
      final resumen = resumenMes(
        ene(1),
        rutina: rutina,
        entrenados: entrenados.difference({ene(21)}),
        hoy: ene(21),
      );
      expect(resumen.adherencia, const Adherencia(previstos: 7, entrenados: 6));
      expect(resumen.adherencia.porcentaje, 86);
      expect(resumen.faltas, 1);
    });

    test('mes anterior al inicio: sin previstos', () {
      final resumen = resumenMes(
        DateTime(2025, 12, 1),
        rutina: rutina,
        entrenados: {DateTime(2025, 12, 20)},
        hoy: hoy,
      );
      expect(resumen.adherencia.porcentaje, isNull);
      expect(resumen.extras, 1);
      expect(resumen.faltas, 0);
    });

    test('mes futuro sin días contables: sin previstos', () {
      final resumen = resumenMes(
        DateTime(2026, 2, 1),
        rutina: rutina,
        entrenados: entrenados,
        hoy: hoy,
      );
      expect(resumen.adherencia.porcentaje, isNull);
    });

    test('sin rutina: sin previstos y todo extra', () {
      final resumen = resumenMes(
        ene(1),
        rutina: null,
        entrenados: entrenados,
        hoy: hoy,
      );
      expect(resumen.adherencia.porcentaje, isNull);
      expect(resumen.extras, 8);
    });

    test('últimas 4 semanas cruzando de diciembre a enero', () {
      // Desde el lunes 15 de diciembre; hoy, sábado 10 de enero: del 14 de
      // diciembre al 10 de enero hay 12 días previstos.
      final desdeDiciembre = rutina.copyWith(
        fechaInicio: DateTime(2025, 12, 15),
      );
      final previstos = [
        DateTime(2025, 12, 15),
        DateTime(2025, 12, 17),
        DateTime(2025, 12, 19),
        DateTime(2025, 12, 22),
        DateTime(2025, 12, 26),
        DateTime(2025, 12, 29),
        DateTime(2025, 12, 31),
        ene(2),
        ene(5),
        ene(7),
        ene(9),
      ];
      final a = ultimas4Semanas(
        rutina: desdeDiciembre,
        entrenados: previstos.toSet(),
        hoy: ene(10),
      );
      // Falta el miércoles 24 de diciembre.
      expect(a, const Adherencia(previstos: 12, entrenados: 11));
      expect(a.porcentaje, 92);
    });
  });

  group('racha', () {
    final conMiercoles = {...entrenados, ene(14)};

    test('ejemplo de la spec: 0, 2 y 3 semanas', () {
      expect(racha(rutina: rutina, entrenados: entrenados, hoy: hoy), 0);
      expect(racha(rutina: rutina, entrenados: conMiercoles, hoy: hoy), 2);
      expect(
        racha(
          rutina: rutina,
          entrenados: {...conMiercoles, ene(23)},
          hoy: ene(23),
        ),
        3,
      );
    });

    test('una falta en la semana en curso rompe la racha', () {
      expect(
        racha(
          rutina: rutina,
          entrenados: conMiercoles.difference({ene(19)}),
          hoy: hoy,
        ),
        0,
      );
    });

    test('no cuenta antes del inicio de la rutina', () {
      final conExtras = {
        ...conMiercoles,
        DateTime(2025, 12, 29),
        DateTime(2025, 12, 31),
        ene(2),
      };
      expect(racha(rutina: rutina, entrenados: conExtras, hoy: hoy), 2);
    });

    test('una semana sin días previstos ni suma ni rompe', () {
      // Mensual desde el 5 de enero: la semana 2 (12–18) no tiene días.
      final mensual = Rutina(
        id: 3,
        nombre: 'Con hueco',
        tipo: TipoRutina.mensual,
        fechaInicio: ene(5),
        dias: [
          for (final s in [1, 3, 4]) ...[dia(s, 1), dia(s, 3), dia(s, 5)],
        ],
      );
      expect(
        racha(
          rutina: mensual,
          entrenados: {ene(5), ene(7), ene(9), ene(19), ene(21)},
          hoy: hoy,
        ),
        1,
      );
    });

    test('sin rutina: 0', () {
      expect(racha(rutina: null, entrenados: conMiercoles, hoy: hoy), 0);
    });
  });

  group('meses', () {
    test('enero de 2026 empieza en jueves: 5 filas de lunes a domingo', () {
      final semanas = semanasDelMes(ene(14));
      expect(semanas, hasLength(5));
      expect(semanas.first, [null, null, null, ene(1), ene(2), ene(3), ene(4)]);
      expect(semanas[1].first, ene(5));
      expect(semanas.last, [
        ene(26),
        ene(27),
        ene(28),
        ene(29),
        ene(30),
        ene(31),
        null,
      ]);
    });

    test('febrero de 2027 empieza en lunes: 4 filas completas', () {
      final semanas = semanasDelMes(DateTime(2027, 2, 10));
      expect(semanas, hasLength(4));
      expect(semanas.first.first, DateTime(2027, 2, 1));
      expect(semanas.last.last, DateTime(2027, 2, 28));
      expect(semanas.expand((s) => s).whereType<DateTime>(), hasLength(28));
    });

    test('sumarMeses cruza de año y devuelve el día 1', () {
      expect(sumarMeses(DateTime(2025, 12, 31), 1), ene(1));
      expect(sumarMeses(ene(22), -1), DateTime(2025, 12, 1));
      expect(sumarMeses(ene(22), -13), DateTime(2024, 12, 1));
    });

    test('puedeAvanzarMes solo antes del mes de hoy', () {
      expect(puedeAvanzarMes(DateTime(2025, 12, 1), hoy: hoy), isTrue);
      expect(puedeAvanzarMes(ene(1), hoy: hoy), isFalse);
      expect(puedeAvanzarMes(ene(1), hoy: DateTime(2026, 2, 1)), isTrue);
    });
  });
}
