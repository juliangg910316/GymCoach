import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/medida.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/models/zona_medida.dart';
import 'package:gym_coach/ui/medidas/view_model/medidas_cubit.dart';
import 'package:gym_coach/ui/medidas/view_model/medidas_state.dart';

import '../../../fakes/fake_medida_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';

void main() {
  // Ejemplo de la spec: hoy, jueves 22 de enero de 2026.
  DateTime ahora() => DateTime(2026, 1, 22, 8);
  DateTime ene(int d) => DateTime(2026, 1, d);
  Medida m(ZonaMedida zona, int d, double cm) =>
      Medida(zona: zona, dia: ene(d), valorCm: cm);
  final medidas = [
    m(ZonaMedida.cintura, 5, 86),
    m(ZonaMedida.pecho, 5, 100),
    m(ZonaMedida.cintura, 19, 85.2),
    m(ZonaMedida.brazoDerecho, 22, 36.5),
    m(ZonaMedida.cintura, 22, 84.5),
    m(ZonaMedida.pecho, 22, 101),
  ];

  late FakeMedidaRepository repo;
  late FakePreferenciasRepository preferencias;

  setUp(() {
    repo = FakeMedidaRepository(medidas);
    preferencias = FakePreferenciasRepository(const Preferencias());
  });

  MedidasCubit nuevo() => MedidasCubit(
    medidaRepository: repo,
    preferenciasRepository: preferencias,
    ahora: ahora,
  );

  test('carga con el resumen del ejemplo', () async {
    final cubit = nuevo();
    expect(cubit.state.status, MedidasStatus.cargando);
    await cubit.cargar();
    final s = cubit.state;
    expect(s.status, MedidasStatus.listo);
    expect(s.hoy, ene(22));
    expect(s.unidad, UnidadMedida.cm);
    expect(
      [for (final r in s.resumen) r.zona],
      [ZonaMedida.pecho, ZonaMedida.cintura, ZonaMedida.brazoDerecho],
    );
    await cubit.close();
  });

  test(
    'la unidad sale de las preferencias; sin medidas, resumen vacío',
    () async {
      preferencias.preferencias = const Preferencias(
        unidadMedida: UnidadMedida.inch,
      );
      repo.guardadas.clear();
      final cubit = nuevo();
      await cubit.cargar();
      expect(cubit.state.unidad, UnidadMedida.inch);
      expect(cubit.state.resumen, isEmpty);
      await cubit.close();
    },
  );

  test('guardar una sesión recarga', () async {
    final cubit = nuevo();
    await cubit.cargar();
    final ok = await cubit.guardarSesion(ene(22), {
      ZonaMedida.cintura: 84,
      ZonaMedida.cuello: 38,
    });
    expect(ok, isTrue);
    expect(cubit.state.resumen.first.zona, ZonaMedida.cuello);
    expect(
      cubit.state.resumen
          .firstWhere((r) => r.zona == ZonaMedida.cintura)
          .ultima
          .valorCm,
      84,
    );
    await cubit.close();
  });

  test('si falla el guardado devuelve false y no cambia nada', () async {
    final cubit = nuevo();
    await cubit.cargar();
    final antes = cubit.state;
    repo.fallarGuardar = true;
    expect(
      await cubit.guardarSesion(ene(22), {ZonaMedida.cuello: 38}),
      isFalse,
    );
    expect(cubit.state, antes);
    await cubit.close();
  });

  test('error de carga y reintento', () async {
    repo.fallarListar = true;
    final cubit = nuevo();
    await cubit.cargar();
    expect(cubit.state.status, MedidasStatus.error);
    repo.fallarListar = false;
    await cubit.cargar();
    expect(cubit.state.status, MedidasStatus.listo);
    await cubit.close();
  });
}
