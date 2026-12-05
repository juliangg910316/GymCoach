import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/entrenamiento_del_dia.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';

void main() {
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const sentadilla = Ejercicio.predefinido(
    id: 2,
    tipo: EjercicioPredefinido.sentadilla,
  );
  // Jueves 22 de enero de 2026: semana 4 de una mensual que empezó el
  // lunes 29 de diciembre de 2025.
  final jueves = DateTime(2026, 1, 22);

  Rutina mensual(List<DiaRutina> dias) => Rutina(
    id: 1,
    nombre: 'Fuerza',
    tipo: TipoRutina.mensual,
    fechaInicio: DateTime(2025, 12, 29),
    dias: dias,
  );

  const pechoSemana4 = DiaRutina(
    id: 7,
    semana: 4,
    diaSemana: DateTime.thursday,
    nombre: 'Pecho',
    ejercicios: [
      EjercicioPlanificado(
        ejercicio: banca,
        series: 4,
        repsObjetivo: 8,
        pesoObjetivoKg: 45.36,
      ),
      EjercicioPlanificado(ejercicio: sentadilla, series: 2, repsObjetivo: 12),
    ],
  );

  group('previstoPara', () {
    test('sin rutina no hay nada previsto', () {
      expect(previstoPara(null, jueves), isNull);
    });

    test('mensual: el día de la semana del ciclo de esa fecha', () {
      final rutina = mensual([
        pechoSemana4,
        const DiaRutina(
          semana: 1,
          diaSemana: DateTime.thursday,
          ejercicios: [
            EjercicioPlanificado(
              ejercicio: sentadilla,
              series: 3,
              repsObjetivo: 10,
            ),
          ],
        ),
      ]);
      expect(previstoPara(rutina, jueves), pechoSemana4);
      // Una semana después vuelve a la semana 1 del ciclo.
      expect(
        previstoPara(rutina, DateTime(2026, 1, 29))?.ejercicios.single.series,
        3,
      );
    });

    test('semanal: siempre la semana 1', () {
      final rutina = Rutina(
        id: 1,
        nombre: 'Semanal',
        tipo: TipoRutina.semanal,
        fechaInicio: DateTime(2025, 12, 29),
        dias: [pechoSemana4.copyWith(semana: 1)],
      );
      expect(previstoPara(rutina, jueves)?.nombre, 'Pecho');
    });

    test('día de descanso o antes del inicio: nada previsto', () {
      final rutina = mensual([pechoSemana4]);
      expect(previstoPara(rutina, DateTime(2026, 1, 21)), isNull);
      expect(previstoPara(rutina, DateTime(2025, 12, 25)), isNull);
    });
  });

  group('desdePrevisto', () {
    test('tantas series sin hacer como las planificadas, con el objetivo', () {
      final ejercicios = desdePrevisto(pechoSemana4);
      expect(ejercicios, hasLength(2));
      expect(ejercicios[0].ejercicio, banca);
      expect(
        ejercicios[0].series,
        List.filled(4, const Serie(pesoKg: 45.36, reps: 8)),
      );
      expect(ejercicios[1].series, [
        const Serie(reps: 12),
        const Serie(reps: 12),
      ]);
      expect(ejercicios[1].series.first.pesoKg, isNull);
      expect(ejercicios[1].series.first.hecha, isFalse);
    });

    test('10 series planificadas → 10 series', () {
      const dia = DiaRutina(
        semana: 1,
        diaSemana: 1,
        ejercicios: [
          EjercicioPlanificado(ejercicio: banca, series: 10, repsObjetivo: 5),
        ],
      );
      expect(
        desdePrevisto(dia).single.series,
        hasLength(maxSeriesPorEjercicio),
      );
    });
  });

  group('serieNueva', () {
    test('sin series: 10 repeticiones y sin peso', () {
      expect(serieNueva(const []), const Serie(reps: 10));
    });

    test('copia la última serie, sin hacer', () {
      expect(
        serieNueva(const [
          Serie(pesoKg: 60, reps: 8, hecha: true),
          Serie(pesoKg: 57.5, reps: 7, hecha: true),
        ]),
        const Serie(pesoKg: 57.5, reps: 7),
      );
    });
  });

  group('esDiaEntrenado', () {
    Entrenamiento con(List<Serie> series) => Entrenamiento(
      dia: jueves,
      ejercicios: [EjercicioRealizado(ejercicio: banca, series: series)],
    );

    test('sin entrenamiento o sin series hechas no es entrenado', () {
      expect(esDiaEntrenado(null), isFalse);
      expect(esDiaEntrenado(Entrenamiento(dia: jueves)), isFalse);
      expect(esDiaEntrenado(con(const [Serie(reps: 8)])), isFalse);
    });

    test('con una serie hecha es entrenado', () {
      expect(
        esDiaEntrenado(
          con(const [Serie(reps: 8), Serie(pesoKg: 0, reps: 8, hecha: true)]),
        ),
        isTrue,
      );
    });
  });

  test('seriesDeUltimaVez: solo las hechas, de todas sus apariciones', () {
    final entrenamiento = Entrenamiento(
      dia: jueves,
      ejercicios: const [
        EjercicioRealizado(
          ejercicio: banca,
          series: [
            Serie(pesoKg: 60, reps: 8, hecha: true),
            Serie(pesoKg: 60, reps: 8),
          ],
        ),
        EjercicioRealizado(
          ejercicio: sentadilla,
          series: [Serie(pesoKg: 100, reps: 5, hecha: true)],
        ),
        EjercicioRealizado(
          ejercicio: banca,
          series: [Serie(pesoKg: 50, reps: 12, hecha: true)],
        ),
      ],
    );
    expect(seriesDeUltimaVez(entrenamiento, banca.id), const [
      Serie(pesoKg: 60, reps: 8, hecha: true),
      Serie(pesoKg: 50, reps: 12, hecha: true),
    ]);
    expect(seriesDeUltimaVez(entrenamiento, 99), isEmpty);
  });

  test('puedeAvanzar: solo si el día es anterior a hoy', () {
    expect(puedeAvanzar(jueves, hoy: jueves), isFalse);
    expect(puedeAvanzar(DateTime(2026, 1, 21), hoy: jueves), isTrue);
    expect(
      puedeAvanzar(DateTime(2025, 12, 31), hoy: DateTime(2026, 1, 1)),
      isTrue,
    );
    expect(puedeAvanzar(DateTime(2026, 1, 23), hoy: jueves), isFalse);
  });
}
