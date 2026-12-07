import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/registro_peso.dart';
import 'package:gym_coach/ui/cuerpo/widgets/cuerpo_screen.dart';
import 'package:gym_coach/ui/medidas/view_model/medidas_cubit.dart';
import 'package:gym_coach/ui/peso/view_model/peso_cubit.dart';

import '../../../fakes/fake_medida_repository.dart';
import '../../../fakes/fake_peso_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  DateTime ahora() => DateTime(2026, 1, 22, 8);

  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
  }) async {
    final preferencias = FakePreferenciasRepository(const Preferencias());
    await tester.pumpWidget(
      appDePrueba(
        MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => PesoCubit(
                pesoRepository: FakePesoRepository([
                  RegistroPeso(dia: DateTime(2026, 1, 22), pesoKg: 78.2),
                ]),
                preferenciasRepository: preferencias,
                ahora: ahora,
              )..cargar(),
            ),
            BlocProvider(
              create: (_) => MedidasCubit(
                medidaRepository: FakeMedidaRepository(),
                preferenciasRepository: preferencias,
                ahora: ahora,
              )..cargar(),
            ),
          ],
          child: const CuerpoScreen(),
        ),
        locale: locale,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('título, pestañas y se abre en Peso', (tester) async {
    await abrir(tester);
    expect(find.text('Cuerpo'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Peso'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Medidas'), findsOneWidget);
    expect(find.text('78,2 kg · 22 ene'), findsOneWidget);
    expect(find.text('Añadir peso'), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
  });

  testWidgets('en Medidas cambia el botón y desaparece el menú', (
    tester,
  ) async {
    await abrir(tester);
    await tester.tap(find.widgetWithText(Tab, 'Medidas'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Aún no has registrado medidas. Toca Añadir medidas para empezar.',
      ),
      findsOneWidget,
    );
    expect(find.text('Añadir medidas'), findsOneWidget);
    expect(find.text('Añadir peso'), findsNothing);
    expect(find.byIcon(Icons.more_vert), findsNothing);

    // Volver a Peso deslizando.
    await tester.fling(find.byType(TabBarView), const Offset(600, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Añadir peso'), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
  });

  testWidgets('en inglés', (tester) async {
    await abrir(tester, locale: const Locale('en'));
    expect(find.text('Body'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Weight'), findsOneWidget);
    expect(find.widgetWithText(Tab, 'Measurements'), findsOneWidget);
  });
}
