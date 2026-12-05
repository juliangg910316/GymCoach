import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/idioma.dart';
import 'package:gym_coach/main.dart';
import 'package:gym_coach/ui/ajustes/view_model/ajustes_cubit.dart';
import 'package:gym_coach/ui/ajustes/widgets/ajustes_screen.dart';
import 'package:gym_coach/ui/app/view_model/idioma_cubit.dart';

import '../../fakes/fake_preferencias_repository.dart';

void main() {
  late FakePreferenciasRepository repo;

  /// La app real (MaterialApp con el idioma del Cubit) con la pantalla de
  /// Ajustes como única ruta; el móvil de prueba está en francés.
  Future<void> abrir(WidgetTester tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('fr', 'FR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => IdiomaCubit(preferenciasRepository: repo)..cargar(),
        child: GymCoachApp(
          onGenerateRoute: (settings) => MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => BlocProvider(
              create: (_) =>
                  AjustesCubit(preferenciasRepository: repo)..cargar(),
              child: const AjustesScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> elegir(WidgetTester tester, String idioma) async {
    await tester.ensureVisible(find.text(idioma));
    await tester.tap(find.text(idioma));
    await tester.pumpAndSettle();
  }

  Idioma? marcado(WidgetTester tester) => tester
      .widget<RadioGroup<Idioma>>(find.byType(RadioGroup<Idioma>))
      .groupValue;

  setUp(() => repo = FakePreferenciasRepository());

  testWidgets('con Idioma del sistema y el móvil en francés, inglés', (
    tester,
  ) async {
    await abrir(tester);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('System language'), findsOneWidget);
    expect(marcado(tester), Idioma.sistema);
  });

  testWidgets('elegir Português y luego English cambia todo al momento', (
    tester,
  ) async {
    await abrir(tester);
    await elegir(tester, 'Português');
    expect(find.text('Idioma do sistema'), findsOneWidget);
    expect(find.text('Medidas'), findsOneWidget);
    expect(find.text('Settings'), findsNothing);
    expect(marcado(tester), Idioma.pt);
    expect(repo.preferencias.idioma, Idioma.pt);
    // Los nombres de los idiomas no se traducen.
    for (final nombre in ['Español', 'Português', 'English']) {
      expect(find.text(nombre), findsOneWidget);
    }

    await elegir(tester, 'English');
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Measurements'), findsOneWidget);
    expect(marcado(tester), Idioma.en);

    await elegir(tester, 'Español');
    expect(find.text('Ajustes'), findsOneWidget);
    expect(find.text('Idioma del sistema'), findsOneWidget);
  });

  testWidgets('arranca con el idioma guardado', (tester) async {
    repo.preferencias = repo.preferencias.copyWith(idioma: Idioma.es);
    await abrir(tester);
    expect(find.text('Ajustes'), findsOneWidget);
    expect(marcado(tester), Idioma.es);
  });

  testWidgets('si falla el guardado avisa y sigue con el anterior', (
    tester,
  ) async {
    await abrir(tester);
    repo.fallarGuardar = true;
    await elegir(tester, 'Português');
    expect(find.text("Couldn't save. Please try again."), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(marcado(tester), Idioma.sistema);
  });
}
