import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/validaciones_ejercicio.dart';
import 'package:gym_coach/domain/validaciones_rutina.dart';
import 'package:gym_coach/ui/dia_rutina/view_model/dia_rutina_cubit.dart';
import 'package:gym_coach/ui/dia_rutina/view_model/dia_rutina_state.dart';

import '../../../fakes/fake_preferencias_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';

void main() {
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const sentadilla = Ejercicio.predefinido(
    id: 2,
    tipo: EjercicioPredefinido.sentadilla,
  );
  const remo = Ejercicio.predefinido(
    id: 3,
    tipo: EjercicioPredefinido.remoBarra,
  );
  const tresPorDiez = Valido(series: 3, reps: 10);

  EjercicioPlanificado plan(Ejercicio e, [int series = 3, int reps = 10]) =>
      EjercicioPlanificado(ejercicio: e, series: series, repsObjetivo: reps);

  late FakeRutinaRepository rutinas;
  late FakePreferenciasRepository preferencias;
  late DiaRutinaCubit cubit;

  setUp(() {
    rutinas = FakeRutinaRepository(
      Rutina(
        id: 1,
        nombre: 'Fuerza',
        tipo: TipoRutina.mensual,
        fechaInicio: DateTime(2026, 1, 19),
        dias: [
          DiaRutina(
            id: 5,
            semana: 2,
            diaSemana: 1,
            nombre: 'Pecho',
            ejercicios: [plan(banca, 4, 8), plan(sentadilla)],
          ),
        ],
      ),
    );
    preferencias = FakePreferenciasRepository();
    cubit = DiaRutinaCubit(
      rutinaRepository: rutinas,
      preferenciasRepository: preferencias,
    );
  });

  tearDown(() => cubit.close());

  test('carga un día de entrenamiento', () async {
    await cubit.cargar(semana: 2, diaSemana: 1);
    final s = cubit.state;
    expect(s.status, DiaRutinaStatus.listo);
    expect(s.tipo, TipoRutina.mensual);
    expect((s.semana, s.diaSemana), (2, 1));
    expect(s.nombre, 'Pecho');
    expect(s.ejercicios, [plan(banca, 4, 8), plan(sentadilla)]);
    expect(s.unidadPeso, UnidadPeso.kg);
    expect(s.hayCambios, isFalse);
  });

  test('carga un día de descanso vacío y la unidad elegida', () async {
    preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
    await cubit.cargar(semana: 1, diaSemana: 3);
    expect(cubit.state.nombre, '');
    expect(cubit.state.ejercicios, isEmpty);
    expect(cubit.state.unidadPeso, UnidadPeso.lb);
  });

  test('error de carga sin rutina o si fallan las preferencias', () async {
    preferencias.fallarObtener = true;
    await cubit.cargar(semana: 1, diaSemana: 1);
    expect(cubit.state.status, DiaRutinaStatus.error);

    preferencias.fallarObtener = false;
    rutinas.rutina = null;
    await cubit.cargar(semana: 1, diaSemana: 1);
    expect(cubit.state.status, DiaRutinaStatus.error);
  });

  test('añadir al final, editar, quitar y mover marcan cambios', () async {
    await cubit.cargar(semana: 2, diaSemana: 1);
    cubit.anadir(remo, tresPorDiez);
    expect(cubit.state.ejercicios.last, plan(remo));
    expect(cubit.state.hayCambios, isTrue);

    cubit.editar(2, const Valido(series: 5, reps: 5, pesoKg: 60));
    expect(
      cubit.state.ejercicios[2],
      const EjercicioPlanificado(
        ejercicio: remo,
        series: 5,
        repsObjetivo: 5,
        pesoObjetivoKg: 60,
      ),
    );

    cubit.mover(2, 0);
    expect(cubit.state.ejercicios.map((e) => e.ejercicio), [
      remo,
      banca,
      sentadilla,
    ]);
    cubit.mover(0, 2);
    expect(cubit.state.ejercicios.map((e) => e.ejercicio), [
      banca,
      sentadilla,
      remo,
    ]);

    cubit.quitar(1);
    expect(cubit.state.ejercicios.map((e) => e.ejercicio), [banca, remo]);
  });

  test('cambiar el nombre marca cambios', () async {
    await cubit.cargar(semana: 2, diaSemana: 1);
    cubit.cambiarNombre('Pecho y tríceps');
    expect(cubit.state.nombre, 'Pecho y tríceps');
    expect(cubit.state.hayCambios, isTrue);
  });

  test('como máximo 20 ejercicios por día', () async {
    await cubit.cargar(semana: 1, diaSemana: 2);
    for (var i = 0; i < maxEjerciciosPorDia; i++) {
      expect(cubit.state.puedeAnadir, isTrue);
      cubit.anadir(banca, tresPorDiez);
    }
    expect(cubit.state.puedeAnadir, isFalse);
    cubit.anadir(banca, tresPorDiez);
    expect(cubit.state.ejercicios, hasLength(maxEjerciciosPorDia));
  });

  test('validarEjercicio usa la unidad elegida: 100 lb → 45,36 kg', () async {
    preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
    await cubit.cargar(semana: 1, diaSemana: 1);
    expect(
      cubit.validarEjercicio(series: '4', reps: '8', peso: '100'),
      const Valido(series: 4, reps: 8, pesoKg: 45.36),
    );
    expect(
      cubit.validarEjercicio(series: '0', reps: '8', peso: ''),
      const ConErrores(errorSeries: true),
    );
  });

  test('guardar guarda nombre limpio y ejercicios en orden', () async {
    await cubit.cargar(semana: 2, diaSemana: 1);
    cubit
      ..cambiarNombre('  Pecho y tríceps ')
      ..mover(1, 0);
    await cubit.guardar();
    expect(cubit.state.status, DiaRutinaStatus.guardado);
    final dia = rutinas.rutina!.dia(2, 1);
    expect(dia.nombre, 'Pecho y tríceps');
    expect(dia.ejercicios, [plan(sentadilla), plan(banca, 4, 8)]);
  });

  test('guardar sin ejercicios deja el día de descanso', () async {
    await cubit.cargar(semana: 2, diaSemana: 1);
    cubit
      ..quitar(0)
      ..quitar(0);
    await cubit.guardar();
    expect(cubit.state.status, DiaRutinaStatus.guardado);
    expect(rutinas.rutina!.dia(2, 1).esDescanso, isTrue);
  });

  test('un nombre de más de 40 caracteres no se guarda', () async {
    await cubit.cargar(semana: 2, diaSemana: 1);
    cubit.cambiarNombre('a' * 41);
    await cubit.guardar();
    expect(cubit.state.errorNombre, ErrorNombre.demasiadoLargo);
    expect(cubit.state.status, DiaRutinaStatus.listo);
    expect(rutinas.rutina!.dia(2, 1).nombre, 'Pecho');
  });

  test('un error al guardar conserva la lista', () async {
    await cubit.cargar(semana: 2, diaSemana: 1);
    cubit.anadir(remo, tresPorDiez);
    rutinas.fallarGuardar = true;
    await cubit.guardar();
    expect(cubit.state.status, DiaRutinaStatus.listo);
    expect(cubit.state.falloGuardar, isTrue);
    expect(cubit.state.ejercicios, hasLength(3));
    expect(cubit.state.hayCambios, isTrue);
  });
}
