import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/validaciones_ejercicio.dart';
import 'package:gym_coach/ui/ejercicio_form/view_model/ejercicio_form_cubit.dart';
import 'package:gym_coach/ui/ejercicio_form/view_model/ejercicio_form_state.dart';

import '../../../fakes/fake_ejercicio_repository.dart';

void main() {
  const nombresPredefinidos = {
    EjercicioPredefinido.pressBanca: 'Press de banca',
    EjercicioPredefinido.sentadilla: 'Sentadilla',
  };

  late FakeEjercicioRepository repo;
  late EjercicioFormCubit cubit;

  setUp(() {
    repo = FakeEjercicioRepository([
      const Ejercicio.predefinido(id: 1, tipo: EjercicioPredefinido.pressBanca),
      const Ejercicio.predefinido(id: 2, tipo: EjercicioPredefinido.sentadilla),
      const Ejercicio.propio(
        id: 10,
        nombre: 'Remo T',
        grupo: GrupoMuscular.espalda,
      ),
      const Ejercicio.propio(
        id: 11,
        nombre: 'Curl araña',
        grupo: GrupoMuscular.biceps,
      ),
    ]);
    cubit = EjercicioFormCubit(ejercicioRepository: repo);
  });

  tearDown(() => cubit.close());

  Future<void> guardar() => cubit.guardar(nombresPredefinidos);

  test('un formulario nuevo empieza vacío y listo', () async {
    await cubit.cargar(null);
    expect(cubit.state.status, EjercicioFormStatus.listo);
    expect(cubit.state.id, isNull);
    expect(cubit.state.nombre, '');
    expect(cubit.state.grupo, isNull);
    expect(cubit.state.enUso, isFalse);
  });

  test('editar carga el nombre, el grupo y si está en uso', () async {
    repo.enUso.add(10);
    await cubit.cargar(10);
    expect(cubit.state.status, EjercicioFormStatus.listo);
    expect(cubit.state.id, 10);
    expect(cubit.state.nombre, 'Remo T');
    expect(cubit.state.grupo, GrupoMuscular.espalda);
    expect(cubit.state.enUso, isTrue);
  });

  test('cargar un ejercicio que no existe o predefinido da error', () async {
    await cubit.cargar(999);
    expect(cubit.state.status, EjercicioFormStatus.error);

    await cubit.cargar(1);
    expect(cubit.state.status, EjercicioFormStatus.error);
  });

  test('sin nombre ni grupo muestra los dos errores y no guarda', () async {
    await cubit.cargar(null);
    await guardar();
    expect(cubit.state.errorNombre, ErrorNombre.vacio);
    expect(cubit.state.errorGrupo, isTrue);
    expect(cubit.state.status, EjercicioFormStatus.listo);
    expect(repo.ejercicios, hasLength(4));
  });

  test('cada error se borra al cambiar su campo', () async {
    await cubit.cargar(null);
    await guardar();
    cubit.cambiarNombre('Algo');
    expect(cubit.state.errorNombre, isNull);
    expect(cubit.state.errorGrupo, isTrue);
    cubit.cambiarGrupo(GrupoMuscular.pecho);
    expect(cubit.state.errorGrupo, isFalse);
  });

  test('nombre demasiado largo', () async {
    await cubit.cargar(null);
    cubit
      ..cambiarNombre('a' * 41)
      ..cambiarGrupo(GrupoMuscular.pecho);
    await guardar();
    expect(cubit.state.errorNombre, ErrorNombre.demasiadoLargo);
  });

  test('repetido contra un predefinido y contra otro propio', () async {
    await cubit.cargar(null);
    cubit
      ..cambiarNombre('press de BANCA')
      ..cambiarGrupo(GrupoMuscular.pecho);
    await guardar();
    expect(cubit.state.errorNombre, ErrorNombre.repetido);

    cubit.cambiarNombre(' curl arana ');
    await guardar();
    expect(cubit.state.errorNombre, ErrorNombre.repetido);
  });

  test('editar sin cambiar el nombre no cuenta como repetido', () async {
    await cubit.cargar(10);
    cubit.cambiarNombre('REMO T');
    await guardar();
    expect(cubit.state.errorNombre, isNull);
    expect(cubit.state.status, EjercicioFormStatus.guardado);
  });

  test('crear un propio válido lo guarda y termina en guardado', () async {
    await cubit.cargar(null);
    cubit
      ..cambiarNombre('  Remo Pendlay ')
      ..cambiarGrupo(GrupoMuscular.espalda);
    await guardar();
    expect(cubit.state.status, EjercicioFormStatus.guardado);
    expect(
      repo.ejercicios.whereType<Propio>().map((e) => e.nombre),
      contains('Remo Pendlay'),
    );
  });

  test('editar guarda el nuevo grupo', () async {
    await cubit.cargar(10);
    cubit.cambiarGrupo(GrupoMuscular.hombros);
    await guardar();
    expect(cubit.state.status, EjercicioFormStatus.guardado);
    final editado = repo.ejercicios.firstWhere((e) => e.id == 10);
    expect(editado.grupoMuscular, GrupoMuscular.hombros);
  });

  test('si falla el guardado avisa y conserva el nombre y el grupo', () async {
    await cubit.cargar(null);
    cubit
      ..cambiarNombre('Remo Pendlay')
      ..cambiarGrupo(GrupoMuscular.espalda);
    repo.fallarGuardar = true;
    await guardar();
    expect(cubit.state.status, EjercicioFormStatus.listo);
    expect(cubit.state.fallo, FalloFormulario.guardar);
    expect(cubit.state.nombre, 'Remo Pendlay');
    expect(cubit.state.grupo, GrupoMuscular.espalda);

    repo.fallarGuardar = false;
    await guardar();
    expect(cubit.state.fallo, isNull);
    expect(cubit.state.status, EjercicioFormStatus.guardado);
  });

  test('borrar un propio que no está en uso lo elimina', () async {
    await cubit.cargar(10);
    await cubit.borrar();
    expect(cubit.state.status, EjercicioFormStatus.borrado);
    expect(repo.ejercicios.map((e) => e.id), isNot(contains(10)));
  });

  test('borrar un propio en uso lo archiva', () async {
    repo.enUso.add(10);
    await cubit.cargar(10);
    await cubit.borrar();
    expect(cubit.state.status, EjercicioFormStatus.borrado);
    final archivado = repo.ejercicios.firstWhere((e) => e.id == 10);
    expect(archivado.estaArchivado, isTrue);
  });

  test('si falla el borrado avisa y conserva el formulario', () async {
    await cubit.cargar(10);
    repo.fallarBorrar = true;
    await cubit.borrar();
    expect(cubit.state.status, EjercicioFormStatus.listo);
    expect(cubit.state.fallo, FalloFormulario.borrar);
    expect(cubit.state.nombre, 'Remo T');
  });
}
