import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/sesion_ejercicio.dart';
import 'package:gym_coach/domain/progreso.dart';

void main() {
  // Ejemplos de la spec 007: hoy, jueves 22 de enero de 2026.
  DateTime ene(int d) => DateTime(2026, 1, d);
  Serie s(double kg, int reps) => Serie(pesoKg: kg, reps: reps, hecha: true);
  SesionEjercicio ses(int d, List<Serie> series) =>
      SesionEjercicio(dia: ene(d), series: series);

  // Press de banca (solo las series hechas; la de 65 × 5 del 15 ene no).
  final press = [
    ses(8, [s(60, 8), s(60, 8), s(57.5, 7)]),
    ses(15, [s(62.5, 6), s(60, 8)]),
    ses(22, [s(65, 3), s(60, 10)]),
  ];

  // Dominadas, todas a peso 0.
  final dominadas = [
    ses(8, [s(0, 8), s(0, 7)]),
    ses(15, [s(0, 10), s(0, 6)]),
    ses(22, [s(0, 9), s(0, 9)]),
  ];

  group('unoRm y volumen', () {
    test('1RM estimado con Epley', () {
      expect(unoRm(s(60, 8)), closeTo(76, 1e-9));
      expect(unoRm(s(57.5, 7)), closeTo(70.92, 0.01));
      expect(unoRm(s(62.5, 6)), closeTo(75, 1e-9));
      expect(unoRm(s(65, 3)), closeTo(71.5, 1e-9));
      expect(unoRm(s(60, 10)), closeTo(80, 1e-9));
      expect(unoRm(s(10, 5)), closeTo(11.67, 0.01));
    });

    test('peso sin escribir cuenta como 0', () {
      expect(unoRm(const Serie(reps: 10, hecha: true)), 0);
    });

    test('volumen de cada sesión', () {
      expect(volumen(press[0]), closeTo(1362.5, 1e-9));
      expect(volumen(press[1]), closeTo(855, 1e-9));
      expect(volumen(press[2]), closeTo(795, 1e-9));
    });

    test('repeticiones de una sesión', () {
      expect(repsDeSesion(dominadas[0]), 15);
      expect(repsDeSesion(dominadas[1]), 16);
      expect(repsDeSesion(dominadas[2]), 18);
    });
  });

  group('esDePesoCorporal', () {
    test('Dominadas sí; Press de banca no', () {
      expect(esDePesoCorporal(dominadas), isTrue);
      expect(esDePesoCorporal(press), isFalse);
    });

    test('con lastre deja de serlo', () {
      final conLastre = [
        ...dominadas.take(2),
        ses(22, [s(0, 9), s(0, 9), s(10, 5)]),
      ];
      expect(esDePesoCorporal(conLastre), isFalse);
    });

    test('sin sesiones no lo es', () {
      expect(esDePesoCorporal(const []), isFalse);
    });
  });

  group('calcularRecords', () {
    test('sin sesiones, null', () {
      expect(calcularRecords(const []), isNull);
    });

    test('Press de banca: los tres récords del ejemplo', () {
      final r = calcularRecords(press)! as RecordsConPeso;
      expect(r.pesoMaximo.dia, ene(22));
      expect(r.pesoMaximo.indice, 0);
      expect(r.pesoMaximo.serie, s(65, 3));
      expect(r.pesoMaximo.valor, 65);

      expect(r.mejor1Rm.dia, ene(22));
      expect(r.mejor1Rm.indice, 1);
      expect(r.mejor1Rm.serie, s(60, 10));
      expect(r.mejor1Rm.valor, closeTo(80, 1e-9));

      expect(r.mayorVolumen.dia, ene(8));
      expect(r.mayorVolumen.valor, closeTo(1362.5, 1e-9));
    });

    test('empate de 1RM: lo tiene la serie más antigua', () {
      final r = calcularRecords(press.take(2).toList())! as RecordsConPeso;
      expect(r.mejor1Rm.dia, ene(8));
      expect(r.mejor1Rm.indice, 0);
      expect(r.mejor1Rm.valor, closeTo(76, 1e-9));
      expect(r.pesoMaximo.dia, ene(15));
      expect(r.pesoMaximo.serie, s(62.5, 6));
    });

    test('con el mismo peso gana la de más repeticiones', () {
      final r =
          calcularRecords([
                ses(8, [s(65, 3)]),
                ses(15, [s(65, 5)]),
              ])!
              as RecordsConPeso;
      expect(r.pesoMaximo.dia, ene(15));
      expect(r.pesoMaximo.serie, s(65, 5));
    });

    test('igualar el peso máximo no quita el récord', () {
      final r =
          calcularRecords([
                ses(8, [s(65, 3)]),
                ses(15, [s(65, 3)]),
              ])!
              as RecordsConPeso;
      expect(r.pesoMaximo.dia, ene(8));
    });

    test('Dominadas: récords de repeticiones', () {
      final r = calcularRecords(dominadas)! as RecordsPesoCorporal;
      expect(r.maxReps.dia, ene(15));
      expect(r.maxReps.indice, 0);
      expect(r.maxReps.valor, 10);
      expect(r.masRepsSesion.dia, ene(22));
      expect(r.masRepsSesion.valor, 18);
    });

    test('Dominadas con lastre: récords con peso', () {
      final r =
          calcularRecords([
                ...dominadas.take(2),
                ses(22, [s(0, 9), s(0, 9), s(10, 5)]),
              ])!
              as RecordsConPeso;
      expect(r.pesoMaximo.serie, s(10, 5));
      expect(r.pesoMaximo.indice, 2);
      expect(r.mejor1Rm.valor, closeTo(11.67, 0.01));
      expect(r.mayorVolumen.dia, ene(22));
      expect(r.mayorVolumen.valor, closeTo(50, 1e-9));
    });

    test(
      'una serie de peso 0 no tiene el peso máximo si hay otra con peso',
      () {
        final r =
            calcularRecords([
                  ses(8, [s(0, 20), s(20, 5)]),
                ])!
                as RecordsConPeso;
        expect(r.pesoMaximo.indice, 1);
        expect(r.mejor1Rm.indice, 1);
      },
    );
  });

  group('puntosDeProgreso e historialDeProgreso', () {
    test('peso máximo por sesión', () {
      final puntos = puntosDeProgreso(press);
      expect([for (final p in puntos) p.dia], [ene(8), ene(15), ene(22)]);
      expect([for (final p in puntos) p.valor], [60, 62.5, 65]);
    });

    test('peso corporal: máximo de repeticiones por sesión', () {
      expect(
        [for (final p in puntosDeProgreso(dominadas)) p.valor],
        [8, 10, 9],
      );
    });

    test('historial de la más reciente a la más antigua', () {
      expect(
        [for (final h in historialDeProgreso(press)) h.dia],
        [ene(22), ene(15), ene(8)],
      );
    });
  });

  group('conDiaMostrado y seriesConRecord', () {
    const banca = Ejercicio.predefinido(
      id: 1,
      tipo: EjercicioPredefinido.pressBanca,
    );
    const domin = Ejercicio.predefinido(
      id: 2,
      tipo: EjercicioPredefinido.dominadas,
    );
    Serie sinHacer(double kg, int reps) => Serie(pesoKg: kg, reps: reps);
    Entrenamiento dia(int d, List<EjercicioRealizado> ejercicios) =>
        Entrenamiento(dia: ene(d), ejercicios: ejercicios);
    EjercicioRealizado banc(List<Serie> series) =>
        EjercicioRealizado(ejercicio: banca, series: series);

    final historial = {1: press, 2: dominadas};
    final dia22 = dia(22, [
      banc([s(65, 3), s(60, 10)]),
    ]);
    final dia15 = dia(15, [
      banc([s(62.5, 6), s(60, 8), sinHacer(65, 5)]),
    ]);

    test('sustituye el día mostrado por lo que hay en pantalla', () {
      final sesiones = conDiaMostrado(
        press,
        1,
        dia(22, [
          banc([s(70, 2)]),
        ]),
      );
      expect(sesiones.map((x) => x.dia), [ene(8), ene(15), ene(22)]);
      expect(sesiones.last.series, [s(70, 2)]);
    });

    test('añade el día en su sitio si es nuevo', () {
      final sesiones = conDiaMostrado(
        press,
        1,
        dia(10, [
          banc([s(50, 5)]),
        ]),
      );
      expect(sesiones.map((x) => x.dia), [ene(8), ene(10), ene(15), ene(22)]);
    });

    test('quita el día si se queda sin series hechas', () {
      final sesiones = conDiaMostrado(
        press,
        1,
        dia(22, [
          banc([sinHacer(65, 3)]),
        ]),
      );
      expect(sesiones.map((x) => x.dia), [ene(8), ene(15)]);
    });

    test('22 ene: récord en 65 × 3 y en 60 × 10', () {
      expect(seriesConRecord(historial, dia22), {
        (ejercicio: 0, serie: 0),
        (ejercicio: 0, serie: 1),
      });
    });

    test('15 ene: ninguna, sus récords los superó el 22 ene', () {
      expect(seriesConRecord(historial, dia15), isEmpty);
    });

    test('al desmarcar 65 × 3 del 22 ene, el peso máximo vuelve al 15 ene', () {
      final sinEl65 = {
        1: conDiaMostrado(
          press,
          1,
          dia(22, [
            banc([sinHacer(65, 3), s(60, 10)]),
          ]),
        ),
      };
      expect(seriesConRecord(sinEl65, dia15), {(ejercicio: 0, serie: 0)});
      expect(
        seriesConRecord(
          sinEl65,
          dia(22, [
            banc([sinHacer(65, 3), s(60, 10)]),
          ]),
        ),
        {(ejercicio: 0, serie: 1)},
      );
    });

    test('mismo ejercicio dos veces y serie sin hacer intercalada', () {
      // Hechas del 22 ene en orden: 65 × 3 (k=0), 60 × 10 (k=1).
      final repetido = dia(22, [
        banc([sinHacer(40, 10), s(65, 3)]),
        const EjercicioRealizado(ejercicio: domin, series: []),
        banc([s(60, 10)]),
      ]);
      expect(seriesConRecord(historial, repetido), {
        (ejercicio: 0, serie: 1),
        (ejercicio: 2, serie: 0),
      });
    });

    test('peso corporal: solo el máximo de repeticiones', () {
      expect(
        seriesConRecord(
          historial,
          dia(15, [
            EjercicioRealizado(ejercicio: domin, series: [s(0, 10), s(0, 6)]),
          ]),
        ),
        {(ejercicio: 0, serie: 0)},
      );
    });

    test('ejercicio sin historial: su única serie hecha es récord', () {
      expect(
        seriesConRecord(
          const {},
          dia(22, [
            banc([s(40, 5)]),
          ]),
        ),
        {(ejercicio: 0, serie: 0)},
      );
    });

    test('RNF-4: 15.000 series en bastante menos de 1 s', () {
      final sesiones = [
        for (var d = 0; d < 1250; d++)
          SesionEjercicio(
            dia: DateTime(2023, 1, 1).add(Duration(days: d)),
            series: [
              for (var i = 0; i < 12; i++) s(40 + (d % 50) + i * 0.5, 8),
            ],
          ),
      ];
      final hoy = dia(0, [
        banc([s(100, 5)]),
      ]).copyWith(dia: DateTime(2026, 12, 8));
      final reloj = Stopwatch()..start();
      calcularRecords(sesiones);
      seriesConRecord({1: sesiones}, hoy);
      reloj.stop();
      expect(reloj.elapsedMilliseconds, lessThan(300));
    });
  });
}
