import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/routing/route_names.dart';
import 'package:gym_coach/ui/rutina/view_model/rutina_cubit.dart';
import 'package:gym_coach/ui/rutina/widgets/rutina_screen.dart';

import '../../../fakes/fake_rutina_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  // Jueves 22 de enero de 2026.
  DateTime ahora() => DateTime(2026, 1, 22, 10);

  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const sentadilla = Ejercicio.predefinido(
    id: 2,
    tipo: EjercicioPredefinido.sentadilla,
  );
  const planificado = EjercicioPlanificado(
    ejercicio: banca,
    series: 3,
    repsObjetivo: 10,
  );

  Rutina rutina({
    TipoRutina tipo = TipoRutina.mensual,
    DateTime? inicio,
    List<DiaRutina> dias = const [],
  }) => Rutina(
    id: 1,
    nombre: 'Fuerza',
    tipo: tipo,
    fechaInicio: inicio ?? DateTime(2025, 12, 29),
    dias: dias,
  );

  late FakeRutinaRepository repo;
  late List<RouteSettings> rutas;

  Future<void> abrir(
    WidgetTester tester, {
    Rutina? inicial,
    Locale locale = const Locale('es'),
  }) async {
    // Pantalla de móvil alta para que se vean los 7 días.
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    repo = FakeRutinaRepository(inicial);
    rutas = [];
    await tester.pumpWidget(
      appDePrueba(
        BlocProvider(
          create: (_) =>
              RutinaCubit(rutinaRepository: repo, ahora: ahora)..cargar(),
          child: const RutinaScreen(),
        ),
        locale: locale,
        onGenerateRoute: (settings) {
          rutas.add(settings);
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const Scaffold(body: Text('Ruta de prueba')),
          );
        },
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> volver(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
  }

  Future<void> menu(WidgetTester tester, String opcion) async {
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text(opcion).last);
    await tester.pumpAndSettle();
  }

  testWidgets('sin rutina: mensaje y Crear rutina abre el formulario', (
    tester,
  ) async {
    await abrir(tester);
    expect(find.textContaining('Aún no tienes rutina'), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsNothing);

    await tester.tap(find.text('Crear rutina'));
    await tester.pumpAndSettle();
    expect(rutas.single.name, RouteNames.rutinaForm);
    expect(rutas.single.arguments, false);

    final cargas = repo.vecesObtenido;
    await volver(tester);
    expect(repo.vecesObtenido, cargas + 1);
  });

  testWidgets('mensual en pt: 7 días, semana y día de hoy marcados', (
    tester,
  ) async {
    await abrir(
      tester,
      locale: const Locale('pt'),
      inicial: rutina(
        dias: const [
          DiaRutina(
            semana: 4,
            diaSemana: 1,
            nombre: 'Peito',
            ejercicios: [
              planificado,
              EjercicioPlanificado(
                ejercicio: sentadilla,
                series: 4,
                repsObjetivo: 8,
              ),
            ],
          ),
          DiaRutina(semana: 4, diaSemana: 3, ejercicios: [planificado]),
        ],
      ),
    );
    expect(find.text('Fuerza'), findsOneWidget);
    expect(find.text('Mensal (4 semanas)'), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNWidgets(4));
    expect(find.text('Semana 4 · Hoje'), findsOneWidget);
    for (final dia in [
      'Segunda-feira',
      'Terça-feira',
      'Quarta-feira',
      'Quinta-feira',
      'Sexta-feira',
      'Sábado',
      'Domingo',
    ]) {
      expect(find.text(dia), findsOneWidget, reason: dia);
    }
    expect(find.text('Peito · 2 exercícios'), findsOneWidget);
    expect(find.text('1 exercício'), findsOneWidget);
    expect(find.text('Descanso'), findsNWidgets(5));
    expect(find.text('Hoje'), findsOneWidget);

    await tester.tap(find.text('Semana 2'));
    await tester.pumpAndSettle();
    expect(find.text('Descanso'), findsNWidgets(7));
    expect(find.text('Hoje'), findsNothing);
  });

  testWidgets('semanal: sin selector de semana ni copiar', (tester) async {
    await abrir(tester, inicial: rutina(tipo: TipoRutina.semanal));
    expect(find.text('Semanal'), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNothing);
    expect(find.text('Copiar la semana anterior'), findsNothing);
    expect(find.text('Hoy'), findsOneWidget);
  });

  testWidgets('antes del inicio: "Empieza el…" y sin marcas de hoy', (
    tester,
  ) async {
    await abrir(tester, inicial: rutina(inicio: DateTime(2026, 1, 26)));
    expect(find.text('Empieza el lunes 26 de enero'), findsOneWidget);
    expect(find.text('Hoy'), findsNothing);
    expect(find.textContaining('· Hoy'), findsNothing);
  });

  testWidgets('copiar la semana anterior: desactivado, directo y con '
      'confirmación', (tester) async {
    await abrir(
      tester,
      inicial: rutina(
        dias: const [
          DiaRutina(semana: 1, diaSemana: 1, ejercicios: [planificado]),
        ],
      ),
    );
    // Semana 4 (la de hoy): la semana 3 está vacía.
    final boton = find.widgetWithText(
      OutlinedButton,
      'Copiar la semana anterior',
    );
    expect(tester.widget<OutlinedButton>(boton).onPressed, isNull);

    await tester.tap(find.text('Semana 1'));
    await tester.pumpAndSettle();
    expect(boton, findsNothing);

    await tester.tap(find.text('Semana 2'));
    await tester.pumpAndSettle();
    await tester.tap(boton);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(repo.rutina?.dia(2, 1).esDescanso, isFalse);
    expect(find.text('1 ejercicio'), findsOneWidget);

    await tester.tap(boton);
    await tester.pumpAndSettle();
    expect(find.text('Se sustituirá lo que hay en la semana 2.'), findsOne);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('un fallo al copiar muestra un aviso', (tester) async {
    await abrir(
      tester,
      inicial: rutina(
        dias: const [
          DiaRutina(semana: 1, diaSemana: 1, ejercicios: [planificado]),
        ],
      ),
    );
    repo.fallarCopiar = true;
    await tester.tap(find.text('Semana 2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copiar la semana anterior'));
    await tester.pumpAndSettle();
    expect(
      find.text('No se pudo copiar la semana. Inténtalo de nuevo.'),
      findsOneWidget,
    );
  });

  testWidgets('menú: Editar abre el formulario en modo edición', (
    tester,
  ) async {
    await abrir(tester, inicial: rutina());
    await menu(tester, 'Editar rutina');
    expect(rutas.single.name, RouteNames.rutinaForm);
    expect(rutas.single.arguments, true);
  });

  testWidgets('menú: Nueva rutina pide confirmación con el nombre', (
    tester,
  ) async {
    await abrir(tester, inicial: rutina());
    await menu(tester, 'Nueva rutina');
    expect(
      find.text(
        'La rutina «Fuerza» se sustituirá. Tus entrenamientos registrados '
        'no se borran.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(rutas, isEmpty);

    await menu(tester, 'Nueva rutina');
    await tester.tap(find.text('Aceptar'));
    await tester.pumpAndSettle();
    expect(rutas.single.arguments, false);
  });

  testWidgets('menú: Borrar rutina confirma y vuelve el estado vacío', (
    tester,
  ) async {
    await abrir(tester, inicial: rutina());
    await menu(tester, 'Borrar rutina');
    expect(
      find.text(
        '¿Borrar la rutina «Fuerza»? Tus entrenamientos registrados no se '
        'borran.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Borrar'));
    await tester.pumpAndSettle();
    expect(repo.rutina, isNull);
    expect(find.text('Crear rutina'), findsOneWidget);
  });

  testWidgets('error de carga con Reintentar', (tester) async {
    repo = FakeRutinaRepository();
    await abrir(tester, inicial: rutina());
    repo.fallarObtener = true;
    await tester.tap(find.text('Semana 1'));
    await tester.pumpAndSettle();
    await menu(tester, 'Editar rutina');
    await volver(tester);
    expect(find.text('Reintentar'), findsOneWidget);
    repo.fallarObtener = false;
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('Fuerza'), findsOneWidget);
  });

  testWidgets('tocar un día abre su pantalla y al volver recarga', (
    tester,
  ) async {
    await abrir(tester, inicial: rutina());
    await tester.tap(find.text('Jueves'));
    await tester.pumpAndSettle();
    expect(rutas.single.name, RouteNames.diaRutina);
    expect(rutas.single.arguments, (semana: 4, diaSemana: DateTime.thursday));

    final cargas = repo.vecesObtenido;
    await volver(tester);
    expect(repo.vecesObtenido, cargas + 1);
  });
}
