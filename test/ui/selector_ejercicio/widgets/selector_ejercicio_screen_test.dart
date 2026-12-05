import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/ui/ejercicios/view_model/ejercicios_cubit.dart';
import 'package:gym_coach/ui/selector_ejercicio/widgets/selector_ejercicio_screen.dart';

import '../../../fakes/fake_ejercicio_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const remo = Ejercicio.propio(
    id: 3,
    nombre: 'Remo T',
    grupo: GrupoMuscular.espalda,
  );
  const archivado = Ejercicio.propio(
    id: 4,
    nombre: 'Viejo',
    grupo: GrupoMuscular.pecho,
    archivado: true,
  );

  late Object? devuelto;

  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
  }) async {
    devuelto = 'sin respuesta';
    final repo = FakeEjercicioRepository([banca, remo, archivado]);
    await tester.pumpWidget(
      appDePrueba(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                devuelto = await Navigator.of(context).push<Ejercicio>(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider(
                      create: (_) =>
                          EjerciciosCubit(ejercicioRepository: repo)..cargar(),
                      child: const SelectorEjercicioScreen(),
                    ),
                  ),
                );
              },
              child: const Text('Abrir'),
            ),
          ),
        ),
        locale: locale,
      ),
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
  }

  testWidgets('catálogo sin archivados y con título', (tester) async {
    await abrir(tester);
    expect(find.text('Elegir ejercicio'), findsOneWidget);
    expect(find.text('Press de banca'), findsOneWidget);
    expect(find.text('Remo T'), findsOneWidget);
    expect(find.text('Viejo'), findsNothing);
    // Sin botón de crear ejercicio.
    expect(find.text('Añadir ejercicio'), findsNothing);
  });

  testWidgets('en pt: título y nombres traducidos', (tester) async {
    await abrir(tester, locale: const Locale('pt'));
    expect(find.text('Escolher exercício'), findsOneWidget);
    expect(find.text('Supino reto'), findsOneWidget);
  });

  testWidgets('la búsqueda filtra el catálogo', (tester) async {
    await abrir(tester);
    await tester.enterText(find.byType(TextField), 'remo');
    await tester.pumpAndSettle();
    expect(find.text('Remo T'), findsOneWidget);
    expect(find.text('Press de banca'), findsNothing);
  });

  testWidgets('tocar un predefinido lo devuelve', (tester) async {
    await abrir(tester);
    await tester.tap(find.text('Press de banca'));
    await tester.pumpAndSettle();
    expect(devuelto, banca);
    expect(find.byType(SelectorEjercicioScreen), findsNothing);
  });

  testWidgets('tocar un propio lo devuelve', (tester) async {
    await abrir(tester);
    await tester.tap(find.text('Remo T'));
    await tester.pumpAndSettle();
    expect(devuelto, remo);
  });

  testWidgets('volver sin elegir no devuelve nada', (tester) async {
    await abrir(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(devuelto, isNull);
  });
}
