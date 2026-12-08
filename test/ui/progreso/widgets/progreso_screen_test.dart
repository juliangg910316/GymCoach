import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/ui/progreso/view_model/progreso_cubit.dart';
import 'package:gym_coach/ui/progreso/widgets/progreso_screen.dart';

import '../../../fakes/fake_entrenamiento_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  // Ejemplos de la spec 007: hoy, jueves 22 de enero de 2026.
  DateTime ahora() => DateTime(2026, 1, 22, 8);
  Serie s(double kg, int reps) => Serie(pesoKg: kg, reps: reps, hecha: true);
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const dominadas = Ejercicio.predefinido(
    id: 2,
    tipo: EjercicioPredefinido.dominadas,
  );

  late FakeEntrenamientoRepository entrenamientos;
  late FakePreferenciasRepository preferencias;

  void guardar(int d, Ejercicio ejercicio, List<Serie> series) {
    final dia = DateTime(2026, 1, d);
    final previo =
        entrenamientos.guardados[dia.toIso8601String().substring(0, 10)];
    entrenamientos.guardados[dia.toIso8601String().substring(
      0,
      10,
    )] = Entrenamiento(
      dia: dia,
      ejercicios: [
        ...?previo?.ejercicios,
        EjercicioRealizado(ejercicio: ejercicio, series: series),
      ],
    );
  }

  setUp(() {
    entrenamientos = FakeEntrenamientoRepository();
    guardar(8, banca, [s(60, 8), s(60, 8), s(57.5, 7)]);
    guardar(15, banca, [
      s(62.5, 6),
      s(60, 8),
      const Serie(pesoKg: 65, reps: 5),
    ]);
    guardar(22, banca, [s(65, 3), s(60, 10)]);
    guardar(8, dominadas, [s(0, 8), s(0, 7)]);
    guardar(15, dominadas, [s(0, 10), s(0, 6)]);
    guardar(22, dominadas, [s(0, 9), s(0, 9)]);
    preferencias = FakePreferenciasRepository(const Preferencias());
  });

  Future<void> abrir(
    WidgetTester tester, {
    Ejercicio ejercicio = banca,
    Locale locale = const Locale('es'),
  }) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      appDePrueba(
        BlocProvider(
          create: (_) => ProgresoCubit(
            entrenamientoRepository: entrenamientos,
            preferenciasRepository: preferencias,
            ahora: ahora,
          )..cargar(ejercicio),
          child: const ProgresoScreen(),
        ),
        locale: locale,
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder fila(String titulo, String subtitulo) => find.ancestor(
    of: find.text(subtitulo),
    matching: find.widgetWithText(ListTile, titulo),
  );

  testWidgets('título, récords, gráfica e historial en kg', (tester) async {
    await abrir(tester);
    expect(find.widgetWithText(AppBar, 'Press de banca'), findsOneWidget);
    expect(find.text('Récords'), findsOneWidget);
    expect(fila('Peso máximo', '65 kg × 3 · 22 ene'), findsOneWidget);
    expect(
      fila('Mejor 1RM estimado', '80 kg · 60 kg × 10 · 22 ene'),
      findsOneWidget,
    );
    expect(fila('Mayor volumen', '1362,5 kg · 8 ene'), findsOneWidget);
    expect(find.byType(LineChart), findsOneWidget);
    expect(find.text('Historial'), findsOneWidget);
    expect(fila('22 ene', '65 kg × 3 · 60 kg × 10'), findsOneWidget);
    expect(fila('15 ene', '62,5 kg × 6 · 60 kg × 8'), findsOneWidget);
    expect(
      fila('8 ene', '60 kg × 8 · 60 kg × 8 · 57,5 kg × 7'),
      findsOneWidget,
    );
    final dias = [
      for (final t in [
        '65 kg × 3 · 60 kg × 10',
        '62,5 kg × 6 · 60 kg × 8',
        '60 kg × 8 · 60 kg × 8 · 57,5 kg × 7',
      ])
        tester.getTopLeft(find.text(t)).dy,
    ];
    expect(dias, orderedEquals([...dias]..sort()));
  });

  testWidgets('en lb', (tester) async {
    preferencias = FakePreferenciasRepository(
      const Preferencias(unidadPeso: UnidadPeso.lb),
    );
    await abrir(tester);
    expect(find.text('143,3 lb × 3 · 22 ene'), findsOneWidget);
    expect(find.text('176,4 lb · 132,3 lb × 10 · 22 ene'), findsOneWidget);
    expect(find.text('3003,8 lb · 8 ene'), findsOneWidget);
  });

  testWidgets('peso corporal: récords en repeticiones', (tester) async {
    await abrir(tester, ejercicio: dominadas);
    expect(find.widgetWithText(AppBar, 'Dominadas'), findsOneWidget);
    expect(fila('Máximo de repeticiones', '10 reps · 15 ene'), findsOneWidget);
    expect(
      fila('Más repeticiones en una sesión', '18 reps · 22 ene'),
      findsOneWidget,
    );
    expect(find.text('Peso máximo'), findsNothing);
    expect(fila('22 ene', '× 9 · × 9'), findsOneWidget);
  });

  testWidgets('una sola sesión: mensaje en lugar de la gráfica', (
    tester,
  ) async {
    entrenamientos.guardados
      ..remove('2026-01-08')
      ..remove('2026-01-15');
    await abrir(tester);
    expect(find.byType(LineChart), findsNothing);
    expect(
      find.text(
        'Entrena este ejercicio al menos 2 días en este periodo para ver la '
        'gráfica.',
      ),
      findsOneWidget,
    );
    expect(fila('Peso máximo', '65 kg × 3 · 22 ene'), findsOneWidget);
  });

  testWidgets('sin series hechas: mensaje de vacío', (tester) async {
    entrenamientos.guardados.clear();
    await abrir(tester);
    expect(
      find.text(
        'Aún no hay series hechas de este ejercicio. Márcalas como hechas en '
        'Hoy para ver tu progreso.',
      ),
      findsOneWidget,
    );
    expect(find.text('Récords'), findsNothing);
    expect(find.text('Historial'), findsNothing);
  });

  testWidgets('error con Reintentar', (tester) async {
    entrenamientos.fallarSesiones = true;
    await abrir(tester);
    expect(find.text('Reintentar'), findsOneWidget);
    entrenamientos.fallarSesiones = false;
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('Récords'), findsOneWidget);
  });

  testWidgets('en inglés', (tester) async {
    await abrir(tester, locale: const Locale('en'));
    expect(find.widgetWithText(AppBar, 'Bench press'), findsOneWidget);
    expect(find.text('Records'), findsOneWidget);
    expect(find.text('Heaviest weight'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('65 kg × 3 · Jan 22'), findsOneWidget);
  });

  testWidgets('en portugués', (tester) async {
    await abrir(tester, locale: const Locale('pt'));
    expect(find.widgetWithText(AppBar, 'Supino reto'), findsOneWidget);
    expect(find.text('Recordes'), findsOneWidget);
    expect(find.text('Melhor 1RM estimado'), findsOneWidget);
    expect(find.text('Histórico'), findsOneWidget);
  });
}
