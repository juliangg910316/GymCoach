import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/routing/route_names.dart';
import 'package:gym_coach/ui/dia_rutina/view_model/dia_rutina_cubit.dart';
import 'package:gym_coach/ui/dia_rutina/widgets/dia_rutina_screen.dart';

import '../../../fakes/fake_preferencias_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );

  late FakeRutinaRepository rutinas;
  late FakePreferenciasRepository preferencias;

  /// Abre el día (semana 1, lunes) encima de una pantalla de inicio. El
  /// selector de ejercicios se sustituye por uno que devuelve Press de banca.
  Future<void> abrir(
    WidgetTester tester, {
    TipoRutina tipo = TipoRutina.mensual,
    List<EjercicioPlanificado> ejercicios = const [],
    UnidadPeso unidad = UnidadPeso.kg,
    Locale locale = const Locale('es'),
  }) async {
    rutinas = FakeRutinaRepository(
      Rutina(
        id: 1,
        nombre: 'Fuerza',
        tipo: tipo,
        fechaInicio: DateTime(2026, 1, 19),
        dias: [
          if (ejercicios.isNotEmpty)
            DiaRutina(id: 9, semana: 1, diaSemana: 1, ejercicios: ejercicios),
        ],
      ),
    );
    preferencias = FakePreferenciasRepository(Preferencias(unidadPeso: unidad));
    await tester.pumpWidget(
      appDePrueba(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BlocProvider(
                    create: (_) => DiaRutinaCubit(
                      rutinaRepository: rutinas,
                      preferenciasRepository: preferencias,
                    )..cargar(semana: 1, diaSemana: 1),
                    child: const DiaRutinaScreen(semana: 1, diaSemana: 1),
                  ),
                ),
              ),
              child: const Text('Abrir'),
            ),
          ),
        ),
        locale: locale,
        onGenerateRoute: (settings) {
          expect(settings.name, RouteNames.selectorEjercicio);
          return MaterialPageRoute<Ejercicio>(
            settings: settings,
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.of(context).pop(banca),
                child: const Text('Elegir banca'),
              ),
            ),
          );
        },
      ),
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
  }

  Finder campoDialogo(int i) => find
      .descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      )
      .at(i);

  Future<void> anadirBanca(WidgetTester tester) async {
    await tester.tap(find.text('Añadir ejercicio'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elegir banca'));
    await tester.pumpAndSettle();
  }

  testWidgets('título con la semana en una rutina mensual', (tester) async {
    await abrir(tester);
    expect(find.text('Lunes · Semana 1'), findsOneWidget);
  });

  testWidgets('título sin la semana en una rutina semanal', (tester) async {
    await abrir(tester, tipo: TipoRutina.semanal);
    expect(find.text('Lunes'), findsOneWidget);
  });

  testWidgets('añadir en 3 toques con 3 × 10 por defecto', (tester) async {
    await abrir(tester);
    await anadirBanca(tester); // toques 1 y 2
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(tester.widget<TextField>(campoDialogo(0)).controller?.text, '3');
    expect(tester.widget<TextField>(campoDialogo(1)).controller?.text, '10');
    expect(tester.widget<TextField>(campoDialogo(2)).controller?.text, '');
    await tester.tap(find.text('Aceptar')); // toque 3
    await tester.pumpAndSettle();
    expect(find.text('Press de banca'), findsOneWidget);
    expect(find.text('3 × 10'), findsOneWidget);
  });

  testWidgets('errores del diálogo', (tester) async {
    await abrir(tester);
    await anadirBanca(tester);
    await tester.enterText(campoDialogo(0), '0');
    await tester.enterText(campoDialogo(1), '101');
    await tester.enterText(campoDialogo(2), 'abc');
    await tester.tap(find.text('Aceptar'));
    await tester.pumpAndSettle();
    expect(find.text('Entre 1 y 10'), findsOneWidget);
    expect(find.text('Entre 1 y 100'), findsOneWidget);
    expect(find.text('Peso no válido'), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Press de banca'), findsNothing);
  });

  testWidgets('el peso se muestra en lb y se edita en lb', (tester) async {
    await abrir(
      tester,
      unidad: UnidadPeso.lb,
      ejercicios: const [
        EjercicioPlanificado(
          ejercicio: banca,
          series: 4,
          repsObjetivo: 8,
          pesoObjetivoKg: 45.36,
        ),
      ],
    );
    expect(find.text('4 × 8 · 100 lb'), findsOneWidget);

    await tester.tap(find.text('Press de banca'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(campoDialogo(2)).controller?.text, '100');
    await tester.enterText(campoDialogo(2), '110');
    await tester.tap(find.text('Aceptar'));
    await tester.pumpAndSettle();
    expect(find.text('4 × 8 · 110 lb'), findsOneWidget);
  });

  testWidgets('el mismo peso en kg: 45,4 kg', (tester) async {
    await abrir(
      tester,
      ejercicios: const [
        EjercicioPlanificado(
          ejercicio: banca,
          series: 4,
          repsObjetivo: 8,
          pesoObjetivoKg: 45.36,
        ),
      ],
    );
    expect(find.text('4 × 8 · 45,4 kg'), findsOneWidget);
  });

  testWidgets('quitar un ejercicio', (tester) async {
    await abrir(
      tester,
      ejercicios: const [
        EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
      ],
    );
    await tester.tap(find.byTooltip('Quitar'));
    await tester.pumpAndSettle();
    expect(find.text('Press de banca'), findsNothing);
  });

  testWidgets('Añadir desactivado con 20 ejercicios', (tester) async {
    await abrir(
      tester,
      ejercicios: List.filled(
        20,
        const EjercicioPlanificado(
          ejercicio: banca,
          series: 3,
          repsObjetivo: 10,
        ),
      ),
    );
    final boton = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text('Añadir ejercicio'),
        matching: find.bySubtype<ButtonStyleButton>(),
      ),
    );
    expect(boton.onPressed, isNull);
  });

  testWidgets('volver sin cambios cierra; con cambios pregunta', (
    tester,
  ) async {
    await abrir(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(DiaRutinaScreen), findsNothing);

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Pecho');
    await tester.pump(); // reconstruye PopScope con el cambio
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('¿Descartar los cambios?'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.byType(DiaRutinaScreen), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Descartar'));
    await tester.pumpAndSettle();
    expect(find.byType(DiaRutinaScreen), findsNothing);
    expect(rutinas.rutina?.dias, isEmpty);
  });

  testWidgets('Guardar guarda el día y cierra', (tester) async {
    await abrir(tester);
    await tester.enterText(find.byType(TextField), 'Pecho y tríceps');
    await anadirBanca(tester);
    await tester.tap(find.text('Aceptar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.byType(DiaRutinaScreen), findsNothing);
    final lunes = rutinas.rutina!.dia(1, 1);
    expect(lunes.nombre, 'Pecho y tríceps');
    expect(lunes.ejercicios.single.ejercicio, banca);
  });

  testWidgets('en pt: título, botón y campos del diálogo', (tester) async {
    await abrir(tester, locale: const Locale('pt'));
    expect(find.text('Segunda-feira · Semana 1'), findsOneWidget);
    await tester.tap(find.text('Adicionar exercício'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elegir banca'));
    await tester.pumpAndSettle();
    expect(find.text('Supino reto'), findsOneWidget);
    expect(find.text('Séries'), findsOneWidget);
    expect(find.text('Repetições'), findsOneWidget);
    expect(find.text('Peso alvo'), findsOneWidget);
  });

  testWidgets('mantener pulsado y arrastrar reordena los ejercicios', (
    tester,
  ) async {
    const sentadilla = Ejercicio.predefinido(
      id: 2,
      tipo: EjercicioPredefinido.sentadilla,
    );
    await abrir(
      tester,
      ejercicios: const [
        EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
        EjercicioPlanificado(ejercicio: sentadilla, series: 5, repsObjetivo: 5),
      ],
    );
    final gesto = await tester.startGesture(
      tester.getCenter(find.text('Press de banca')),
    );
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 100));
    await gesto.moveBy(const Offset(0, 200));
    await tester.pump();
    await gesto.moveBy(const Offset(0, 50));
    await tester.pump();
    await gesto.up();
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      tester.getTopLeft(find.text('Sentadilla')).dy,
      lessThan(tester.getTopLeft(find.text('Press de banca')).dy),
    );
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(rutinas.rutina!.dia(1, 1).ejercicios.map((e) => e.ejercicio), [
      sentadilla,
      banca,
    ]);
  });
}
