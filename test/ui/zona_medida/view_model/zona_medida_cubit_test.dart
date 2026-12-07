import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/medida.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/models/zona_medida.dart';
import 'package:gym_coach/domain/periodo_grafica.dart';
import 'package:gym_coach/ui/zona_medida/view_model/zona_medida_cubit.dart';
import 'package:gym_coach/ui/zona_medida/view_model/zona_medida_state.dart';

import '../../../fakes/fake_medida_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';

void main() {
  DateTime ahora() => DateTime(2026, 1, 22, 8);
  DateTime ene(int d) => DateTime(2026, 1, d);
  Medida m(ZonaMedida zona, DateTime dia, double cm) =>
      Medida(zona: zona, dia: dia, valorCm: cm);
  final cintura = [
    m(ZonaMedida.cintura, DateTime(2025, 11, 1), 88),
    m(ZonaMedida.cintura, ene(5), 86),
    m(ZonaMedida.cintura, ene(19), 85.2),
    m(ZonaMedida.cintura, ene(22), 84.5),
  ];

  late FakeMedidaRepository repo;
  late FakePreferenciasRepository preferencias;

  setUp(() {
    repo = FakeMedidaRepository([
      ...cintura,
      m(ZonaMedida.pecho, ene(22), 101),
      m(ZonaMedida.brazoDerecho, ene(22), 36.5),
    ]);
    preferencias = FakePreferenciasRepository(
      const Preferencias(unidadMedida: UnidadMedida.inch),
    );
  });

  ZonaMedidaCubit nuevo() => ZonaMedidaCubit(
    medidaRepository: repo,
    preferenciasRepository: preferencias,
    ahora: ahora,
  );

  test(
    'carga solo su zona, con la unidad, el periodo y el historial',
    () async {
      final cubit = nuevo();
      expect(cubit.state.status, ZonaMedidaStatus.cargando);
      await cubit.cargar(ZonaMedida.cintura);
      final s = cubit.state;
      expect(s.status, ZonaMedidaStatus.listo);
      expect(s.zona, ZonaMedida.cintura);
      expect(s.hoy, ene(22));
      expect(s.unidad, UnidadMedida.inch);
      expect(s.medidas, cintura);
      expect(s.periodo, PeriodoGrafica.dias90);
      expect(s.delPeriodo, cintura);
      expect(s.historial.first.medida, cintura.last);
      expect(s.historial.first.diferenciaCm, closeTo(-0.7, 1e-9));
      await cubit.close();
    },
  );

  test('cambiar el periodo no vuelve a leer', () async {
    final cubit = nuevo();
    await cubit.cargar(ZonaMedida.cintura);
    cubit.cambiarPeriodo(PeriodoGrafica.dias30);
    expect(cubit.state.delPeriodo, cintura.sublist(1));
    cubit.cambiarPeriodo(PeriodoGrafica.todo);
    expect(cubit.state.delPeriodo, cintura);
    expect(repo.llamadasListar, 1);
    await cubit.close();
  });

  test('editar con cambio de fecha y borrar recargan', () async {
    final cubit = nuevo();
    await cubit.cargar(ZonaMedida.cintura);
    expect(
      await cubit.guardar(
        m(ZonaMedida.cintura, ene(20), 85),
        sustituye: ene(19),
      ),
      isTrue,
    );
    expect(
      [for (final x in cubit.state.medidas) x.dia],
      [DateTime(2025, 11, 1), ene(5), ene(20), ene(22)],
    );
    expect(await cubit.borrar(ene(5)), isTrue);
    expect(cubit.state.medidas, hasLength(3));
    expect(cubit.state.status, ZonaMedidaStatus.listo);
    await cubit.close();
  });

  test('borrar la última medida de la zona: sinMedidas', () async {
    final cubit = nuevo();
    await cubit.cargar(ZonaMedida.brazoDerecho);
    expect(await cubit.borrar(ene(22)), isTrue);
    expect(cubit.state.status, ZonaMedidaStatus.sinMedidas);
    await cubit.close();
  });

  test('si falla guardar o borrar devuelve false sin cambios', () async {
    final cubit = nuevo();
    await cubit.cargar(ZonaMedida.cintura);
    final antes = cubit.state;
    repo
      ..fallarGuardar = true
      ..fallarBorrar = true;
    expect(await cubit.guardar(m(ZonaMedida.cintura, ene(22), 80)), isFalse);
    expect(await cubit.borrar(ene(22)), isFalse);
    expect(cubit.state, antes);
    await cubit.close();
  });

  test('error de carga y reintento con la misma zona', () async {
    repo.fallarListar = true;
    final cubit = nuevo();
    await cubit.cargar(ZonaMedida.cintura);
    expect(cubit.state.status, ZonaMedidaStatus.error);
    expect(cubit.state.zona, ZonaMedida.cintura);
    repo.fallarListar = false;
    await cubit.cargar(ZonaMedida.cintura);
    expect(cubit.state.status, ZonaMedidaStatus.listo);
    await cubit.close();
  });
}
