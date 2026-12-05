import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/ui/rutina/view_model/rutina_cubit.dart';
import 'package:gym_coach/ui/rutina/view_model/rutina_state.dart';

import '../../../fakes/fake_rutina_repository.dart';

void main() {
  // Jueves 22 de enero de 2026, por la tarde.
  DateTime ahora() => DateTime(2026, 1, 22, 18, 30);

  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const lunesS3 = DiaRutina(
    id: 1,
    semana: 3,
    diaSemana: 1,
    ejercicios: [
      EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
    ],
  );

  Rutina mensual({DateTime? inicio, List<DiaRutina> dias = const []}) => Rutina(
    id: 1,
    nombre: 'Fuerza',
    tipo: TipoRutina.mensual,
    fechaInicio: inicio ?? DateTime(2025, 12, 29),
    dias: dias,
  );

  late FakeRutinaRepository repo;
  late RutinaCubit cubit;

  void crear([Rutina? rutina]) {
    repo = FakeRutinaRepository(rutina);
    cubit = RutinaCubit(rutinaRepository: repo, ahora: ahora);
  }

  tearDown(() => cubit.close());

  test('sin rutina queda listo y vacío', () async {
    crear();
    await cubit.cargar();
    expect(cubit.state.status, RutinaStatus.listo);
    expect(cubit.state.rutina, isNull);
  });

  test('semanal: semana 1 y el jueves es hoy', () async {
    crear(
      Rutina(
        id: 1,
        nombre: 'Semanal',
        tipo: TipoRutina.semanal,
        fechaInicio: DateTime(2025, 12, 29),
      ),
    );
    await cubit.cargar();
    expect(cubit.state.semanaElegida, 1);
    expect(cubit.state.semanaHoy, 1);
    expect(cubit.state.diaHoy, DateTime.thursday);
    expect(cubit.state.haEmpezado, isTrue);
  });

  test('mensual: abre en la semana de hoy (4) con el día de hoy', () async {
    crear(mensual());
    await cubit.cargar();
    expect(cubit.state.status, RutinaStatus.listo);
    expect(cubit.state.rutina, mensual());
    expect(cubit.state.semanaElegida, 4);
    expect(cubit.state.semanaHoy, 4);
    expect(cubit.state.diaHoy, DateTime.thursday);
  });

  test('antes del inicio: semana 1, sin semana ni día de hoy', () async {
    crear(mensual(inicio: DateTime(2026, 1, 26)));
    await cubit.cargar();
    expect(cubit.state.semanaElegida, 1);
    expect(cubit.state.semanaHoy, isNull);
    expect(cubit.state.diaHoy, isNull);
    expect(cubit.state.haEmpezado, isFalse);
  });

  test('elegirSemana cambia la semana y se conserva al recargar', () async {
    crear(mensual());
    await cubit.cargar();
    cubit.elegirSemana(2);
    expect(cubit.state.semanaElegida, 2);
    await cubit.cargar();
    expect(cubit.state.semanaElegida, 2);
  });

  test('copiar la semana anterior recarga la rutina', () async {
    crear(mensual(dias: [lunesS3]));
    await cubit.cargar();
    final cargas = repo.vecesObtenido;
    await cubit.copiarSemanaAnterior();
    expect(repo.vecesObtenido, cargas + 1);
    expect(cubit.state.rutina?.dia(4, 1).esDescanso, isFalse);
    expect(cubit.state.fallo, isNull);
  });

  test('un fallo al copiar se indica y conserva la rutina', () async {
    crear(mensual(dias: [lunesS3]));
    await cubit.cargar();
    repo.fallarCopiar = true;
    await cubit.copiarSemanaAnterior();
    expect(cubit.state.status, RutinaStatus.listo);
    expect(cubit.state.fallo, FalloRutina.copiar);
    expect(cubit.state.rutina, mensual(dias: [lunesS3]));
  });

  test('borrar deja el estado sin rutina', () async {
    crear(mensual());
    await cubit.cargar();
    await cubit.borrar();
    expect(cubit.state.rutina, isNull);
    expect(cubit.state.status, RutinaStatus.listo);
  });

  test('un fallo al borrar se indica y conserva la rutina', () async {
    crear(mensual());
    await cubit.cargar();
    repo.fallarBorrar = true;
    await cubit.borrar();
    expect(cubit.state.fallo, FalloRutina.borrar);
    expect(cubit.state.rutina, mensual());
  });

  test('error de carga y reintento', () async {
    crear(mensual());
    repo.fallarObtener = true;
    await cubit.cargar();
    expect(cubit.state.status, RutinaStatus.error);
    repo.fallarObtener = false;
    await cubit.cargar();
    expect(cubit.state.status, RutinaStatus.listo);
  });
}
