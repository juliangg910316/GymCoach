import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/idioma.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/ui/ajustes/view_model/ajustes_cubit.dart';
import 'package:gym_coach/ui/ajustes/widgets/ajustes_screen.dart';

import '../../../fakes/fake_preferencias_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  late FakePreferenciasRepository repo;

  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
  }) async {
    await tester.pumpWidget(
      appDePrueba(
        BlocProvider(
          create: (_) => AjustesCubit(preferenciasRepository: repo)..cargar(),
          child: const AjustesScreen(),
        ),
        locale: locale,
        preferencias: repo,
      ),
    );
    await tester.pumpAndSettle();
  }

  bool marcado<T>(WidgetTester tester, T valor) {
    final boton = tester.widget<SegmentedButton<T>>(
      find.byType(SegmentedButton<T>),
    );
    return boton.selected.contains(valor);
  }

  setUp(() => repo = FakePreferenciasRepository());

  testWidgets('muestra las dos opciones con la unidad actual marcada', (
    tester,
  ) async {
    repo.preferencias = const Preferencias(unidadMedida: UnidadMedida.inch);
    await abrir(tester);
    expect(find.text('Peso'), findsOneWidget);
    expect(find.text('Medidas'), findsOneWidget);
    expect(marcado(tester, UnidadPeso.kg), isTrue);
    expect(marcado(tester, UnidadMedida.inch), isTrue);
  });

  testWidgets('en inglés usa sus textos', (tester) async {
    await abrir(tester, locale: const Locale('en'));
    expect(find.text('Weight'), findsOneWidget);
    expect(find.text('Measurements'), findsOneWidget);
  });

  testWidgets('tocar lb cambia la unidad de peso', (tester) async {
    await abrir(tester);
    await tester.tap(find.text('lb'));
    await tester.pumpAndSettle();
    expect(repo.preferencias.unidadPeso, UnidadPeso.lb);
    expect(marcado(tester, UnidadPeso.lb), isTrue);
  });

  testWidgets('si falla el guardado avisa y no cambia la selección', (
    tester,
  ) async {
    await abrir(tester);
    repo.fallarGuardar = true;
    await tester.tap(find.text('in'));
    await tester.pumpAndSettle();
    expect(
      find.text('No se pudo guardar. Inténtalo de nuevo.'),
      findsOneWidget,
    );
    expect(marcado(tester, UnidadMedida.cm), isTrue);
  });

  testWidgets('la opción Idioma tiene 4 valores con el actual marcado', (
    tester,
  ) async {
    repo.preferencias = const Preferencias(idioma: Idioma.pt);
    await abrir(tester);
    expect(find.text('Idioma'), findsOneWidget);
    for (final opcion in [
      'Idioma del sistema',
      'Español',
      'Português',
      'English',
    ]) {
      expect(find.text(opcion), findsOneWidget, reason: opcion);
    }
    expect(find.byType(RadioListTile<Idioma>), findsNWidgets(4));
    expect(
      tester
          .widget<RadioGroup<Idioma>>(find.byType(RadioGroup<Idioma>))
          .groupValue,
      Idioma.pt,
    );
    // Las unidades siguen como estaban.
    expect(marcado(tester, UnidadPeso.kg), isTrue);
  });
}
