import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/ui/ajustes/view_model/ajustes_cubit.dart';
import 'package:gym_coach/ui/ejercicios/view_model/ejercicios_cubit.dart';
import 'package:gym_coach/ui/home/widgets/home_screen.dart';

import '../../../fakes/fake_ejercicio_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  late FakeEjercicioRepository ejercicios;

  Future<void> abrir(WidgetTester tester) async {
    ejercicios = FakeEjercicioRepository([
      const Ejercicio.predefinido(id: 1, tipo: EjercicioPredefinido.pressBanca),
    ]);
    await tester.pumpWidget(
      appDePrueba(
        MultiBlocProvider(
          providers: [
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

  testWidgets(
    'tiene las pestañas Ejercicios y Ajustes y empieza en Ejercicios',
    (tester) async {
      await abrir(tester);
      final barra = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(barra.destinations, hasLength(2));
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Ejercicios'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Ajustes'),
        ),
        findsOneWidget,
      );
      expect(pestana(tester), 0);
      expect(find.text('Press de banca'), findsOneWidget);
      expect(find.text('Peso'), findsNothing);
    },
  );

  testWidgets(
    'tocar Ajustes la muestra y la marca; volver recarga el catálogo',
    (tester) async {
      await abrir(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Ajustes'),
        ),
      );
      await tester.pumpAndSettle();
      expect(pestana(tester), 1);
      expect(find.text('Peso'), findsOneWidget);
      expect(find.text('Press de banca'), findsNothing);

      final antes = ejercicios.vecesListado;
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Ejercicios'),
        ),
      );
      await tester.pumpAndSettle();
      expect(pestana(tester), 0);
      expect(ejercicios.vecesListado, antes + 1);
    },
  );
}
