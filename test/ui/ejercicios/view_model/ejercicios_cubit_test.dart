import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/ui/ejercicios/view_model/ejercicios_cubit.dart';
import 'package:gym_coach/ui/ejercicios/view_model/ejercicios_state.dart';

import '../../../fakes/fake_ejercicio_repository.dart';

void main() {
  const nombresEs = {
    EjercicioPredefinido.pressBanca: 'Press de banca',
    EjercicioPredefinido.pressMilitar: 'Press militar',
    EjercicioPredefinido.sentadilla: 'Sentadilla',
  };
  const nombresPt = {
    EjercicioPredefinido.pressBanca: 'Supino reto',
    EjercicioPredefinido.pressMilitar: 'Desenvolvimento militar',
    EjercicioPredefinido.sentadilla: 'Agachamento livre',
  };

  late FakeEjercicioRepository repo;
  late EjerciciosCubit cubit;

  setUp(() {
    repo = FakeEjercicioRepository([
      const Ejercicio.predefinido(id: 1, tipo: EjercicioPredefinido.pressBanca),
      const Ejercicio.predefinido(
        id: 2,
        tipo: EjercicioPredefinido.pressMilitar,
      ),
      const Ejercicio.predefinido(id: 3, tipo: EjercicioPredefinido.sentadilla),
      const Ejercicio.propio(
        id: 4,
        nombre: 'Remo T',
        grupo: GrupoMuscular.espalda,
      ),
    ]);
    cubit = EjerciciosCubit(ejercicioRepository: repo)
      ..actualizarNombres(nombresEs);
  });

  tearDown(() => cubit.close());

  List<String> nombresVisibles() => [
    for (final s in cubit.state.secciones)
      for (final e in s.entradas) e.nombre,
  ];

  test('empieza cargando y pasa a listo con las secciones', () async {
    expect(cubit.state.status, EjerciciosStatus.loading);
    await cubit.cargar();
    expect(cubit.state.status, EjerciciosStatus.ready);
    expect(nombresVisibles(), [
      'Press de banca',
      'Remo T',
      'Press militar',
      'Sentadilla',
    ]);
  });

  test(
    'si falla la carga pasa a error, y reintentar vuelve a cargar',
    () async {
      repo.fallarListar = true;
      await cubit.cargar();
      expect(cubit.state.status, EjerciciosStatus.error);

      repo.fallarListar = false;
      final estados = <EjerciciosStatus>[];
      final sub = cubit.stream.listen((s) => estados.add(s.status));
      await cubit.cargar();
      // Deja que el stream entregue el último estado antes de cancelar.
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      expect(estados, [EjerciciosStatus.loading, EjerciciosStatus.ready]);
    },
  );

  test('buscar y filtrar recalculan las secciones', () async {
    await cubit.cargar();

    cubit.buscar('press');
    expect(nombresVisibles(), ['Press de banca', 'Press militar']);

    cubit.filtrar(GrupoMuscular.hombros);
    expect(nombresVisibles(), ['Press militar']);

    cubit.buscar('');
    expect(nombresVisibles(), ['Press militar']);

    cubit.filtrar(null);
    expect(nombresVisibles(), hasLength(4));
    expect(cubit.state.grupo, isNull);
  });

  test('sin coincidencias las secciones quedan vacías', () async {
    await cubit.cargar();
    cubit.buscar('zzz');
    expect(cubit.state.secciones, isEmpty);
  });

  test('cambiar los nombres (idioma) traduce y reordena', () async {
    await cubit.cargar();
    cubit.actualizarNombres(nombresPt);
    expect(nombresVisibles(), [
      'Supino reto',
      'Remo T',
      'Desenvolvimento militar',
      'Agachamento livre',
    ]);
  });

  test('recargar muestra los cambios del repositorio', () async {
    await cubit.cargar();
    await repo.crear(nombre: 'Aperturas raras', grupo: GrupoMuscular.pecho);
    await cubit.cargar();
    expect(nombresVisibles().first, 'Aperturas raras');
  });
}
