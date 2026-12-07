import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/registro_peso.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/peso_corporal.dart';
import 'package:gym_coach/ui/peso/view_model/peso_cubit.dart';
import 'package:gym_coach/ui/peso/view_model/peso_state.dart';

import '../../../fakes/fake_peso_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';

void main() {
  // Ejemplo de la spec: hoy, jueves 22 de enero de 2026; objetivo 75 kg.
  DateTime ahora() => DateTime(2026, 1, 22, 8);
  DateTime ene(int d) => DateTime(2026, 1, d);
  final registros = [
    RegistroPeso(dia: DateTime(2025, 12, 20), pesoKg: 81),
    RegistroPeso(dia: ene(1), pesoKg: 80),
    RegistroPeso(dia: ene(8), pesoKg: 79.4),
    RegistroPeso(dia: ene(15), pesoKg: 79),
    RegistroPeso(dia: ene(20), pesoKg: 78.6),
    RegistroPeso(dia: ene(22), pesoKg: 78.2),
  ];

  late FakePesoRepository pesos;
  late FakePreferenciasRepository preferencias;

  setUp(() {
    pesos = FakePesoRepository(registros);
    preferencias = FakePreferenciasRepository(
      const Preferencias(pesoObjetivoKg: 75),
    );
  });

  PesoCubit nuevo() => PesoCubit(
    pesoRepository: pesos,
    preferenciasRepository: preferencias,
    ahora: ahora,
  );

  test('carga con el resumen del ejemplo', () async {
    final cubit = nuevo();
    expect(cubit.state.status, PesoStatus.cargando);
    await cubit.cargar();
    final s = cubit.state;
    expect(s.status, PesoStatus.listo);
    expect(s.hoy, ene(22));
    expect(s.actual, registros.last);
    expect(s.cambio7, closeTo(-0.8, 1e-9));
    expect(s.cambio30, closeTo(-2.8, 1e-9));
    expect(s.distancia, (distancia: 3.2, alcanzado: false));
    expect(s.periodo, PeriodoGrafica.dias90);
    expect(s.delPeriodo, registros);
    expect(s.lista.first.registro, registros.last);
    expect(s.unidad, UnidadPeso.kg);
    await cubit.close();
  });

  test('sin objetivo no hay distancia; sin registros, nada', () async {
    preferencias.preferencias = const Preferencias();
    pesos.guardados.clear();
    final cubit = nuevo();
    await cubit.cargar();
    expect(cubit.state.distancia, isNull);
    expect(cubit.state.actual, isNull);
    expect(cubit.state.registros, isEmpty);
    await cubit.close();
  });

  test('cambiar el periodo no vuelve a leer', () async {
    final cubit = nuevo();
    await cubit.cargar();
    cubit.cambiarPeriodo(PeriodoGrafica.dias30);
    expect(cubit.state.delPeriodo, hasLength(5));
    cubit.cambiarPeriodo(PeriodoGrafica.todo);
    expect(cubit.state.delPeriodo, hasLength(6));
    expect(pesos.llamadasListar, 1);
    await cubit.close();
  });

  test('guardar y borrar recargan y conservan el periodo', () async {
    final cubit = nuevo();
    await cubit.cargar();
    cubit.cambiarPeriodo(PeriodoGrafica.dias30);

    expect(
      await cubit.guardar(RegistroPeso(dia: ene(21), pesoKg: 78.4)),
      isTrue,
    );
    expect(cubit.state.registros, hasLength(7));
    expect(cubit.state.periodo, PeriodoGrafica.dias30);

    expect(
      await cubit.guardar(
        RegistroPeso(dia: ene(19), pesoKg: 78.7),
        sustituye: ene(20),
      ),
      isTrue,
    );
    expect(cubit.state.registros.map((r) => r.dia), contains(ene(19)));
    expect(cubit.state.registros.map((r) => r.dia), isNot(contains(ene(20))));

    expect(await cubit.borrar(ene(22)), isTrue);
    expect(cubit.state.actual?.dia, ene(21));
    await cubit.close();
  });

  test(
    'un error al guardar o borrar devuelve false sin cambiar nada',
    () async {
      final cubit = nuevo();
      await cubit.cargar();
      final antes = cubit.state;
      pesos
        ..fallarGuardar = true
        ..fallarBorrar = true;
      expect(
        await cubit.guardar(RegistroPeso(dia: ene(21), pesoKg: 78.4)),
        isFalse,
      );
      expect(await cubit.borrar(ene(22)), isFalse);
      expect(cubit.state, antes);
      await cubit.close();
    },
  );

  test('fijar, quitar y fallar al guardar el objetivo', () async {
    final cubit = nuevo();
    await cubit.cargar();
    expect(await cubit.guardarObjetivo(78), isTrue);
    expect(cubit.state.objetivoKg, 78);
    expect(cubit.state.distancia, (distancia: 0.2, alcanzado: false));

    expect(await cubit.guardarObjetivo(null), isTrue);
    expect(cubit.state.objetivoKg, isNull);

    preferencias.fallarGuardar = true;
    expect(await cubit.guardarObjetivo(70), isFalse);
    expect(cubit.state.objetivoKg, isNull);
    await cubit.close();
  });

  test('error de carga y reintento', () async {
    pesos.fallarListar = true;
    final cubit = nuevo();
    await cubit.cargar();
    expect(cubit.state.status, PesoStatus.error);

    pesos.fallarListar = false;
    preferencias.fallarObtener = true;
    await cubit.cargar();
    expect(cubit.state.status, PesoStatus.error);

    preferencias.fallarObtener = false;
    await cubit.cargar();
    expect(cubit.state.status, PesoStatus.listo);
    await cubit.close();
  });

  test('la unidad de las preferencias', () async {
    preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
    final cubit = nuevo();
    await cubit.cargar();
    expect(cubit.state.unidad, UnidadPeso.lb);
    await cubit.close();
  });
}
