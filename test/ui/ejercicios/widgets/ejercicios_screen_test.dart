import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/ui/ejercicios/view_model/ejercicios_cubit.dart';
import 'package:gym_coach/ui/ejercicios/widgets/ejercicios_screen.dart';

import '../../../fakes/fake_ejercicio_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  late FakeEjercicioRepository repo;

  setUp(() {
    repo = FakeEjercicioRepository([
      const Ejercicio.predefinido(id: 1, tipo: EjercicioPredefinido.pressBanca),
      const Ejercicio.predefinido(
        id: 2,
        tipo: EjercicioPredefinido.pressMilitar,
      ),
      const Ejercicio.propio(
        id: 3,
        nombre: 'Remo T',
        grupo: GrupoMuscular.espalda,
      ),
    ]);
  });

  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
  }) async {
    await tester.pumpWidget(
      appDePrueba(
        BlocProvider(
          create: (_) => EjerciciosCubit(ejercicioRepository: repo)..cargar(),
          child: const EjerciciosScreen(),
        ),
        locale: locale,
        // Sustituye el formulario por una pantalla que muestra su argumento.
        onGenerateRoute: (settings) => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => Scaffold(
            appBar: AppBar(),
            body: Text('FORMULARIO ${settings.name} ${settings.arguments}'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('en español: grupos, nombres traducidos y etiqueta Propio', (
    tester,
  ) async {
    await abrir(tester);
    expect(find.text('Press de banca'), findsOneWidget);
    expect(find.text('Press militar'), findsOneWidget);
    expect(find.text('Remo T'), findsOneWidget);
    expect(find.text('Pecho'), findsWidgets);
    expect(find.text('Propio'), findsOneWidget);
  });

  testWidgets('en portugués: nombres traducidos y etiqueta Próprio', (
    tester,
  ) async {
    await abrir(tester, locale: const Locale('pt'));
    expect(find.text('Supino reto'), findsOneWidget);
    expect(find.text('Desenvolvimento militar'), findsOneWidget);
    expect(find.text('Remo T'), findsOneWidget);
    expect(find.text('Próprio'), findsOneWidget);
  });

  testWidgets('buscar sin coincidencias muestra el mensaje', (tester) async {
    await abrir(tester);
    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(
      find.text(
        'No hay ejercicios que coincidan. Cambia la búsqueda o añade uno propio.',
      ),
      findsOneWidget,
    );
    expect(find.text('Press de banca'), findsNothing);
  });

  testWidgets('el filtro por grupo deja solo ese grupo', (tester) async {
    await abrir(tester);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Hombros'));
    await tester.pumpAndSettle();
    expect(find.text('Press militar'), findsOneWidget);
    expect(find.text('Press de banca'), findsNothing);
    expect(find.text('Remo T'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Todos'));
    await tester.pumpAndSettle();
    expect(find.text('Press de banca'), findsOneWidget);
  });

  testWidgets('si falla la carga muestra el error y Reintentar recarga', (
    tester,
  ) async {
    repo.fallarListar = true;
    await abrir(tester);
    expect(find.text('No se pudieron cargar los datos.'), findsOneWidget);

    repo.fallarListar = false;
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('Press de banca'), findsOneWidget);
  });

  testWidgets('Añadir ejercicio abre el formulario vacío y al volver recarga', (
    tester,
  ) async {
    await abrir(tester);
    await tester.tap(find.text('Añadir ejercicio'));
    await tester.pumpAndSettle();
    expect(find.text('FORMULARIO /ejercicio null'), findsOneWidget);

    final antes = repo.vecesListado;
    await tester.binding.handlePopRoute(); // botón "atrás" del sistema
    await tester.pumpAndSettle();
    expect(repo.vecesListado, antes + 1);
  });

  testWidgets('tocar un propio abre su formulario; un predefinido no', (
    tester,
  ) async {
    await abrir(tester);
    await tester.tap(find.text('Press de banca'));
    await tester.pumpAndSettle();
    expect(find.textContaining('FORMULARIO'), findsNothing);

    await tester.tap(find.text('Remo T'));
    await tester.pumpAndSettle();
    expect(find.text('FORMULARIO /ejercicio 3'), findsOneWidget);
  });
}
