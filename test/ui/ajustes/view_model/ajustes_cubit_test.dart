import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/ui/ajustes/view_model/ajustes_cubit.dart';
import 'package:gym_coach/ui/ajustes/view_model/ajustes_state.dart';

import '../../../fakes/fake_preferencias_repository.dart';

void main() {
  late FakePreferenciasRepository repo;
  late AjustesCubit cubit;

  setUp(() {
    repo = FakePreferenciasRepository();
    cubit = AjustesCubit(preferenciasRepository: repo);
  });

  tearDown(() => cubit.close());

  test('carga las preferencias (por defecto kg y cm)', () async {
    expect(cubit.state.status, AjustesStatus.loading);
    await cubit.cargar();
    expect(cubit.state.status, AjustesStatus.ready);
    expect(cubit.state.preferencias, const Preferencias());
  });

  test('si falla la carga pasa a error', () async {
    repo.fallarObtener = true;
    await cubit.cargar();
    expect(cubit.state.status, AjustesStatus.error);
  });

  test('cambia el peso y la medida por separado', () async {
    await cubit.cargar();

    await cubit.cambiarUnidadPeso(UnidadPeso.lb);
    expect(
      cubit.state.preferencias,
      const Preferencias(unidadPeso: UnidadPeso.lb),
    );

    await cubit.cambiarUnidadMedida(UnidadMedida.inch);
    expect(
      cubit.state.preferencias,
      const Preferencias(
        unidadPeso: UnidadPeso.lb,
        unidadMedida: UnidadMedida.inch,
      ),
    );
    expect(repo.preferencias, cubit.state.preferencias);
  });

  test('si falla el guardado avisa y conserva la selección anterior', () async {
    await cubit.cargar();
    repo.fallarGuardar = true;

    await cubit.cambiarUnidadPeso(UnidadPeso.lb);
    expect(cubit.state.falloGuardar, isTrue);
    expect(cubit.state.preferencias.unidadPeso, UnidadPeso.kg);

    repo.fallarGuardar = false;
    await cubit.cambiarUnidadPeso(UnidadPeso.lb);
    expect(cubit.state.falloGuardar, isFalse);
    expect(cubit.state.preferencias.unidadPeso, UnidadPeso.lb);
  });
}
