import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/validaciones_ejercicio.dart';
import 'package:gym_coach/ui/rutina_form/view_model/rutina_form_cubit.dart';
import 'package:gym_coach/ui/rutina_form/view_model/rutina_form_state.dart';

import '../../../fakes/fake_rutina_repository.dart';

void main() {
  // Jueves 22 de enero de 2026.
  DateTime ahora() => DateTime(2026, 1, 22, 9);

  final actual = Rutina(
    id: 7,
    nombre: 'Fuerza',
    tipo: TipoRutina.mensual,
    fechaInicio: DateTime(2025, 12, 29),
  );

  late FakeRutinaRepository repo;
  late RutinaFormCubit cubit;

  setUp(() {
    repo = FakeRutinaRepository(actual);
    cubit = RutinaFormCubit(rutinaRepository: repo, ahora: ahora);
  });

  tearDown(() => cubit.close());

  test('nueva: valores por defecto', () async {
    await cubit.cargar(editar: false);
    expect(cubit.state.status, RutinaFormStatus.listo);
    expect(cubit.state.editar, isFalse);
    expect(cubit.state.nombre, '');
    expect(cubit.state.tipo, TipoRutina.semanal);
    expect(cubit.state.fechaInicio, DateTime(2026, 1, 19));
    expect(cubit.state.ultimoLunes, DateTime(2026, 1, 26));
  });

  test('errores de nombre al guardar', () async {
    await cubit.cargar(editar: false);
    await cubit.guardar();
    expect(cubit.state.errorNombre, ErrorNombre.vacio);
    cubit.cambiarNombre('a' * 41);
    expect(cubit.state.errorNombre, isNull);
    await cubit.guardar();
    expect(cubit.state.errorNombre, ErrorNombre.demasiadoLargo);
    expect(cubit.state.status, RutinaFormStatus.listo);
    expect(repo.rutina, actual);
  });

  test('una fecha que no es un lunes permitido se rechaza', () async {
    await cubit.cargar(editar: false);
    cubit.cambiarFechaInicio(DateTime(2026, 1, 20));
    expect(cubit.state.fechaInicio, DateTime(2026, 1, 19));
    cubit.cambiarFechaInicio(DateTime(2026, 2, 2));
    expect(cubit.state.fechaInicio, DateTime(2026, 1, 19));
    cubit.cambiarFechaInicio(DateTime(2026, 1, 26));
    expect(cubit.state.fechaInicio, DateTime(2026, 1, 26));
  });

  test('crear sustituye la rutina con los datos del formulario', () async {
    await cubit.cargar(editar: false);
    cubit
      ..cambiarNombre('  Hipertrofia ')
      ..cambiarTipo(TipoRutina.mensual)
      ..cambiarFechaInicio(DateTime(2025, 12, 1));
    await cubit.guardar();
    expect(cubit.state.status, RutinaFormStatus.guardado);
    expect(repo.rutina?.nombre, 'Hipertrofia');
    expect(repo.rutina?.tipo, TipoRutina.mensual);
    expect(repo.rutina?.fechaInicio, DateTime(2025, 12, 1));
    expect(repo.rutina?.id, isNot(7));
  });

  test('editar carga los datos actuales y no cambia el tipo', () async {
    await cubit.cargar(editar: true);
    expect(cubit.state.editar, isTrue);
    expect(cubit.state.nombre, 'Fuerza');
    expect(cubit.state.tipo, TipoRutina.mensual);
    expect(cubit.state.fechaInicio, DateTime(2025, 12, 29));
    cubit
      ..cambiarTipo(TipoRutina.semanal)
      ..cambiarNombre('Otra')
      ..cambiarFechaInicio(DateTime(2026, 1, 19));
    expect(cubit.state.tipo, TipoRutina.mensual);
    await cubit.guardar();
    expect(cubit.state.status, RutinaFormStatus.guardado);
    expect(repo.rutina?.id, 7);
    expect(repo.rutina?.nombre, 'Otra');
    expect(repo.rutina?.tipo, TipoRutina.mensual);
    expect(repo.rutina?.fechaInicio, DateTime(2026, 1, 19));
  });

  test('editar sin rutina o con error de carga es un error', () async {
    repo.rutina = null;
    await cubit.cargar(editar: true);
    expect(cubit.state.status, RutinaFormStatus.error);
  });

  test('un error al guardar conserva los datos escritos', () async {
    await cubit.cargar(editar: false);
    cubit.cambiarNombre('Hipertrofia');
    repo.fallarGuardar = true;
    await cubit.guardar();
    expect(cubit.state.status, RutinaFormStatus.listo);
    expect(cubit.state.falloGuardar, isTrue);
    expect(cubit.state.nombre, 'Hipertrofia');
    expect(repo.rutina, actual);
  });
}
