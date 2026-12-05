import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/ui/entrenamiento/view_model/entrenamiento_cubit.dart';
import 'package:gym_coach/ui/entrenamiento/view_model/entrenamiento_state.dart';

import '../../../fakes/fake_entrenamiento_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';

void main() {
  // Jueves 22 de enero de 2026: semana 4 de una mensual que empezó el
  // lunes 29 de diciembre de 2025.
  DateTime ahora() => DateTime(2026, 1, 22, 18, 30);
  final jueves = DateTime(2026, 1, 22);
  final miercoles = DateTime(2026, 1, 21);

  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const sentadilla = Ejercicio.predefinido(
    id: 2,
    tipo: EjercicioPredefinido.sentadilla,
  );
  const pecho = DiaRutina(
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
    ],
  );
  final rutina = Rutina(
    id: 1,
    nombre: 'Fuerza',
    tipo: TipoRutina.mensual,
    fechaInicio: DateTime(2025, 12, 29),
    dias: const [pecho],
  );

  late FakeRutinaRepository rutinas;
  late FakeEntrenamientoRepository entrenamientos;
  late FakePreferenciasRepository preferencias;
  late EntrenamientoCubit cubit;

  void crear([Rutina? conRutina]) {
    rutinas = FakeRutinaRepository(conRutina);
    entrenamientos = FakeEntrenamientoRepository();
    preferencias = FakePreferenciasRepository();
    cubit = EntrenamientoCubit(
      entrenamientoRepository: entrenamientos,
      rutinaRepository: rutinas,
      preferenciasRepository: preferencias,
      ahora: ahora,
    );
  }

  tearDown(() => cubit.close());

  test('empieza cargando', () {
    crear();
    expect(cubit.state.status, EntrenamientoStatus.cargando);
  });

  test('hoy, con lo previsto: series precargadas sin guardar', () async {
    crear(rutina);
    preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
    await cubit.cargar();
    final s = cubit.state;
    expect(s.status, EntrenamientoStatus.listo);
    expect(s.dia, jueves);
    expect(s.hoy, jueves);
    expect(s.esHoy, isTrue);
    expect(s.puedeAvanzar, isFalse);
    expect(s.previsto, pecho);
    expect(s.tipoRutina, TipoRutina.mensual);
    expect(s.guardado, isFalse);
    expect(s.entrenado, isFalse);
    expect(s.unidadPeso, UnidadPeso.lb);
    expect(s.ejercicios.single.series, hasLength(4));
    expect(s.ejercicios.single.series.first.pesoKg, 45.36);
    expect(entrenamientos.llamadasGuardar, isEmpty);
  });

  test('sin rutina: nada previsto y sin ejercicios', () async {
    crear();
    await cubit.cargar();
    expect(cubit.state.status, EntrenamientoStatus.listo);
    expect(cubit.state.previsto, isNull);
    expect(cubit.state.tipoRutina, isNull);
    expect(cubit.state.ejercicios, isEmpty);
  });

  test('día de descanso: rutina, pero nada previsto', () async {
    crear(rutina);
    await cubit.cargar();
    await cubit.irA(miercoles);
    expect(cubit.state.dia, miercoles);
    expect(cubit.state.tipoRutina, TipoRutina.mensual);
    expect(cubit.state.previsto, isNull);
    expect(cubit.state.ejercicios, isEmpty);
  });

  test(
    'con entrenamiento guardado muestra lo guardado, no la rutina',
    () async {
      crear(rutina);
      entrenamientos.guardados[aTextoIso(jueves)] = Entrenamiento(
        dia: jueves,
        ejercicios: const [
          EjercicioRealizado(
            ejercicio: sentadilla,
            series: [Serie(pesoKg: 100, reps: 5, hecha: true)],
          ),
        ],
      );
      await cubit.cargar();
      expect(cubit.state.guardado, isTrue);
      expect(cubit.state.entrenado, isTrue);
      expect(cubit.state.ejercicios.single.ejercicio, sentadilla);
      // La cabecera sigue mostrando el día de la rutina.
      expect(cubit.state.previsto?.nombre, 'Pecho');
    },
  );

  test('un entrenamiento guardado vacío no vuelve a lo previsto', () async {
    crear(rutina);
    entrenamientos.guardados[aTextoIso(jueves)] = Entrenamiento(dia: jueves);
    await cubit.cargar();
    expect(cubit.state.guardado, isTrue);
    expect(cubit.state.ejercicios, isEmpty);
  });

  test('irA va a días pasados y nunca después de hoy', () async {
    crear(rutina);
    await cubit.cargar();
    await cubit.irA(DateTime(2025, 12, 31, 20));
    expect(cubit.state.dia, DateTime(2025, 12, 31));
    expect(cubit.state.esHoy, isFalse);
    expect(cubit.state.puedeAvanzar, isTrue);
    // Antes del inicio de la rutina: nada previsto.
    expect(cubit.state.previsto, isNull);

    await cubit.irA(DateTime(2026, 1, 30));
    expect(cubit.state.dia, jueves);
    expect(cubit.state.puedeAvanzar, isFalse);
  });

  test('recargar conserva el día mostrado', () async {
    crear(rutina);
    await cubit.cargar();
    await cubit.irA(miercoles);
    await cubit.cargar();
    expect(cubit.state.dia, miercoles);
  });

  test('carga las últimas veces de los ejercicios del día', () async {
    crear(rutina);
    entrenamientos.guardados['2026-01-15'] = Entrenamiento(
      dia: DateTime(2026, 1, 15),
      ejercicios: const [
        EjercicioRealizado(
          ejercicio: banca,
          series: [Serie(pesoKg: 60, reps: 8, hecha: true)],
        ),
      ],
    );
    await cubit.cargar();
    expect(cubit.state.ultimasVeces[banca.id]?.dia, DateTime(2026, 1, 15));
  });

  test('si fallan las últimas veces, se registra igual (sin línea)', () async {
    crear(rutina);
    entrenamientos.fallarUltimasVeces = true;
    await cubit.cargar();
    expect(cubit.state.status, EntrenamientoStatus.listo);
    expect(cubit.state.ultimasVeces, isEmpty);
  });

  test('error al cargar el día, la rutina o las preferencias', () async {
    for (final fallo in [
      () => entrenamientos.fallarObtener = true,
      () => rutinas.fallarObtener = true,
      () => preferencias.fallarObtener = true,
    ]) {
      crear(rutina);
      fallo();
      await cubit.cargar();
      expect(cubit.state.status, EntrenamientoStatus.error);
      await cubit.close();
    }
    crear();
  });
}
