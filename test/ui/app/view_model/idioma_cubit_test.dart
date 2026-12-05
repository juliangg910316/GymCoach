import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/idioma.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/ui/app/view_model/idioma_cubit.dart';
import 'package:gym_coach/ui/app/view_model/idioma_state.dart';

import '../../../fakes/fake_preferencias_repository.dart';

void main() {
  late FakePreferenciasRepository repo;
  late IdiomaCubit cubit;

  setUp(() {
    repo = FakePreferenciasRepository();
    cubit = IdiomaCubit(preferenciasRepository: repo);
  });

  tearDown(() => cubit.close());

  test('empieza cargando', () {
    expect(cubit.state.status, IdiomaStatus.cargando);
  });

  test('sin elegir, Idioma del sistema', () async {
    await cubit.cargar();
    expect(cubit.state.status, IdiomaStatus.listo);
    expect(cubit.state.idioma, Idioma.sistema);
  });

  test('carga el idioma guardado', () async {
    repo.preferencias = const Preferencias(idioma: Idioma.pt);
    await cubit.cargar();
    expect(cubit.state.idioma, Idioma.pt);
  });

  test('si falla la carga, Idioma del sistema y la app sigue', () async {
    repo.fallarObtener = true;
    await cubit.cargar();
    expect(cubit.state.status, IdiomaStatus.listo);
    expect(cubit.state.idioma, Idioma.sistema);
  });

  test('cambiar guarda el idioma y lo aplica', () async {
    await cubit.cargar();
    await cubit.cambiar(Idioma.en);
    expect(cubit.state.idioma, Idioma.en);
    expect(cubit.state.falloGuardar, isFalse);
    expect(repo.preferencias.idioma, Idioma.en);
  });

  test('si falla el guardado, conserva el anterior y lo indica', () async {
    repo.preferencias = const Preferencias(idioma: Idioma.pt);
    await cubit.cargar();
    repo.fallarGuardar = true;
    await cubit.cambiar(Idioma.en);
    expect(cubit.state.idioma, Idioma.pt);
    expect(cubit.state.falloGuardar, isTrue);
  });
}
