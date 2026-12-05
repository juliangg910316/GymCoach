import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/ui/ajustes/view_model/ajustes_cubit.dart';
import 'package:gym_coach/ui/ejercicios/view_model/ejercicios_cubit.dart';
import 'package:gym_coach/ui/home/widgets/home_screen.dart';
import 'package:gym_coach/ui/rutina/view_model/rutina_cubit.dart';

import '../../../fakes/fake_ejercicio_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  late FakeEjercicioRepository ejercicios;
  late FakeRutinaRepository rutinas;

  Future<void> abrir(WidgetTester tester) async {
    ejercicios = FakeEjercicioRepository([
      const Ejercicio.predefinido(id: 1, tipo: EjercicioPredefinido.pressBanca),
    ]);
    rutinas = FakeRutinaRepository();
    await tester.pumpWidget(
      appDePrueba(
        MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => RutinaCubit(
                rutinaRepository: rutinas,
                ahora: () => DateTime(2026, 1, 22),
              )..cargar(),
            ),
            BlocProvider(
              create: (_) =>
                  EjerciciosCubit(ejercicioRepository: ejercicios)..cargar(),
            ),
            BlocProvider(
              create: (_) => AjustesCubit(
                preferenciasRepository: FakePreferenciasRepository(),
              )..cargar(),
            ),
          ],
          child: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  int pestana(WidgetTester tester) =>
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

  Finder enBarra(String texto) => find.descendant(
    of: find.byType(NavigationBar),
    matching: find.text(texto),
  );

  testWidgets('tiene Rutina, Ejercicios y Ajustes y empieza en Rutina', (
    tester,
  ) async {
    await abrir(tester);
    final barra = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(barra.destinations, hasLength(3));
    for (final pestana in ['Rutina', 'Ejercicios', 'Ajustes']) {
      expect(enBarra(pestana), findsOneWidget);
    }
    expect(pestana(tester), 0);
    expect(find.textContaining('Aún no tienes rutina'), findsOneWidget);
    expect(find.text('Press de banca'), findsNothing);
  });

  testWidgets('cambiar de pestaña la muestra y recarga sus datos', (
    tester,
  ) async {
    await abrir(tester);
    final listados = ejercicios.vecesListado;
    await tester.tap(enBarra('Ejercicios'));
    await tester.pumpAndSettle();
    expect(pestana(tester), 1);
    expect(find.text('Press de banca'), findsOneWidget);
    expect(ejercicios.vecesListado, listados + 1);

    await tester.tap(enBarra('Ajustes'));
    await tester.pumpAndSettle();
    expect(pestana(tester), 2);
    expect(find.text('Peso'), findsOneWidget);

    final cargas = rutinas.vecesObtenido;
    await tester.tap(enBarra('Rutina'));
    await tester.pumpAndSettle();
    expect(pestana(tester), 0);
    expect(rutinas.vecesObtenido, cargas + 1);
  });
}
