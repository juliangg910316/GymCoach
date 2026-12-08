import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/routing/route_names.dart';
import 'package:gym_coach/ui/entrenamiento/view_model/entrenamiento_cubit.dart';
import 'package:gym_coach/ui/entrenamiento/widgets/entrenamiento_screen.dart';

import '../../../fakes/fake_entrenamiento_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  // Jueves 22 de enero de 2026: semana 4 de la rutina mensual.
  DateTime ahora() => DateTime(2026, 1, 22, 18, 30);
  final jueves = DateTime(2026, 1, 22);

  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  final rutina = Rutina(
    id: 1,
    nombre: 'Fuerza',
    tipo: TipoRutina.mensual,
    fechaInicio: DateTime(2025, 12, 29),
    dias: const [
      DiaRutina(
        id: 7,
        semana: 4,
        diaSemana: DateTime.thursday,
        nombre: 'Pecho',
        ejercicios: [
          EjercicioPlanificado(
            ejercicio: banca,
            series: 4,
            repsObjetivo: 8,
            pesoObjetivoKg: 45.36,
          ),
        ],
      ),
    ],
  );

  late FakeRutinaRepository rutinas;
  late FakeEntrenamientoRepository entrenamientos;
  late FakePreferenciasRepository preferencias;
  Object? argumentoAsistencia;
  Object? argumentoProgreso;

  setUp(() {
    rutinas = FakeRutinaRepository(rutina);
    entrenamientos = FakeEntrenamientoRepository();
    preferencias = FakePreferenciasRepository();
    argumentoAsistencia = null;
    argumentoProgreso = null;
  });

  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
    Ejercicio? alElegir,
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      appDePrueba(
        BlocProvider(
          create: (_) => EntrenamientoCubit(
            entrenamientoRepository: entrenamientos,
            rutinaRepository: rutinas,
            preferenciasRepository: preferencias,
            ahora: ahora,
          )..cargar(),
          child: const EntrenamientoScreen(),
        ),
        locale: locale,
        onGenerateRoute: (settings) => switch (settings.name) {
          // Asistencia de prueba: guarda el día recibido y vuelve con el 14
          // de enero o sin día.
          RouteNames.asistencia => MaterialPageRoute<DateTime>(
            settings: settings,
            builder: (context) {
              argumentoAsistencia = settings.arguments;
              return Scaffold(
                body: Column(
                  children: [
                    TextButton(
                      onPressed: () =>
                          Navigator.of(context).pop(DateTime(2026, 1, 14)),
                      child: const Text('Volver con el 14'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Volver sin día'),
                    ),
                  ],
                ),
              );
            },
          ),
          RouteNames.cuerpo => MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const Scaffold(body: Text('Pantalla Cuerpo')),
          ),
          RouteNames.progreso => MaterialPageRoute<void>(
            settings: settings,
            builder: (context) {
              argumentoProgreso = settings.arguments;
              return Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Volver del progreso'),
                ),
              );
            },
          ),
          // Selector de prueba: un botón que devuelve [alElegir].
          _ => MaterialPageRoute<Ejercicio>(
            settings: settings,
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.of(context).pop(alElegir),
                child: const Text('Elegir'),
              ),
            ),
          ),
        },
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder botonHoy() => find.widgetWithText(TextButton, 'Hoy');

  IconButton flecha(WidgetTester tester, String tooltip) => tester.widget(
    find.ancestor(
      of: find.byTooltip(tooltip),
      matching: find.byType(IconButton),
    ),
  );

  testWidgets('cabecera de hoy con el día de la rutina y su semana', (
    tester,
  ) async {
    await abrir(tester);
    expect(find.text('Hoy · jueves 22 de enero'), findsOneWidget);
    expect(find.text('Pecho · Semana 4'), findsOneWidget);
    expect(botonHoy(), findsNothing);
    expect(flecha(tester, 'Día siguiente').onPressed, isNull);
    expect(flecha(tester, 'Día anterior').onPressed, isNotNull);
    expect(find.text('Entrenado'), findsNothing);
  });

  testWidgets('día anterior, descanso y volver a hoy', (tester) async {
    await abrir(tester);
    await tester.tap(find.byTooltip('Día anterior'));
    await tester.pumpAndSettle();
    expect(find.text('miércoles 21 de enero'), findsOneWidget);
    expect(find.textContaining('Día de descanso'), findsOneWidget);
    expect(find.text('Añadir ejercicio'), findsOneWidget);
    expect(flecha(tester, 'Día siguiente').onPressed, isNotNull);

    await tester.tap(botonHoy());
    await tester.pumpAndSettle();
    expect(find.text('Hoy · jueves 22 de enero'), findsOneWidget);
  });

  testWidgets('la fecha abre un calendario', (tester) async {
    await abrir(tester);
    await tester.tap(find.text('Hoy · jueves 22 de enero'));
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);
    final dialogo = tester.widget<DatePickerDialog>(
      find.byType(DatePickerDialog),
    );
    expect(dialogo.lastDate, jueves);
  });

  testWidgets('sin rutina explica qué hacer', (tester) async {
    rutinas.rutina = null;
    await abrir(tester);
    expect(find.textContaining('Aún no tienes rutina'), findsOneWidget);
    expect(find.text('Añadir ejercicio'), findsOneWidget);
  });

  testWidgets('un entrenamiento guardado vacío lo dice', (tester) async {
    entrenamientos.guardados[aTextoIso(jueves)] = Entrenamiento(dia: jueves);
    await abrir(tester);
    expect(
      find.text('No hay ejercicios en este entrenamiento.'),
      findsOneWidget,
    );
  });

  testWidgets('series precargadas con el peso objetivo en kg', (tester) async {
    await abrir(tester);
    expect(find.text('Press de banca'), findsOneWidget);
    expect(find.widgetWithText(TextField, '45,36'), findsNWidgets(4));
    expect(find.widgetWithText(TextField, '8'), findsNWidgets(4));
    expect(find.text('kg'), findsWidgets);
  });

  testWidgets('series precargadas en lb', (tester) async {
    preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
    await abrir(tester);
    expect(find.widgetWithText(TextField, '100'), findsNWidgets(4));
    expect(find.text('lb'), findsWidgets);
  });

  testWidgets('un día con una serie hecha muestra Entrenado', (tester) async {
    entrenamientos.guardados[aTextoIso(jueves)] = Entrenamiento(
      dia: jueves,
      ejercicios: const [
        EjercicioRealizado(
          ejercicio: banca,
          series: [Serie(pesoKg: 60, reps: 8, hecha: true)],
        ),
      ],
    );
    await abrir(tester);
    expect(find.text('Entrenado'), findsOneWidget);
    expect(find.widgetWithText(TextField, '60'), findsOneWidget);
  });

  testWidgets('error al cargar con Reintentar', (tester) async {
    entrenamientos.fallarObtener = true;
    await abrir(tester);
    expect(find.text('Reintentar'), findsOneWidget);
    entrenamientos.fallarObtener = false;
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('Press de banca'), findsOneWidget);
  });

  testWidgets('en inglés', (tester) async {
    await abrir(tester, locale: const Locale('en'));
    expect(find.text('Today · Thursday, January 22'), findsOneWidget);
    expect(find.text('Pecho · Week 4'), findsOneWidget);
    expect(find.text('Bench press'), findsOneWidget);
    await tester.tap(find.byTooltip('Previous day'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Rest day'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Today'), findsOneWidget);
  });

  group('registrar series', () {
    Finder casillas() => find.byType(Checkbox);
    Finder campo(int fila, {required bool peso}) =>
        find.byType(TextField).at(fila * 2 + (peso ? 0 : 1));
    Entrenamiento? enBd() => entrenamientos.guardados[aTextoIso(jueves)];

    testWidgets('4 toques marcan 4 series y el día queda Entrenado', (
      tester,
    ) async {
      await abrir(tester);
      for (var i = 0; i < 4; i++) {
        await tester.tap(casillas().at(i));
        await tester.pumpAndSettle();
      }
      expect(find.text('Entrenado'), findsOneWidget);
      expect(enBd()?.ejercicios.single.series.every((s) => s.hecha), isTrue);
      expect(
        tester.widgetList<Checkbox>(casillas()).every((c) => c.value ?? false),
        isTrue,
      );
    });

    testWidgets('reps no válidas: error junto al campo y no se puede marcar', (
      tester,
    ) async {
      await abrir(tester);
      await tester.enterText(campo(0, peso: false), '0');
      await tester.pumpAndSettle();
      expect(find.text('Entre 1 y 100'), findsOneWidget);
      expect(tester.widget<Checkbox>(casillas().first).onChanged, isNull);
      expect(entrenamientos.llamadasGuardar, isEmpty);

      await tester.enterText(campo(0, peso: false), '10');
      await tester.pumpAndSettle();
      expect(find.text('Entre 1 y 100'), findsNothing);
      expect(enBd()?.ejercicios.single.series.first.reps, 10);
    });

    testWidgets('peso no válido', (tester) async {
      await abrir(tester);
      await tester.enterText(campo(1, peso: true), 'abc');
      await tester.pumpAndSettle();
      expect(find.text('Peso no válido'), findsOneWidget);
    });

    testWidgets('el peso se escribe en lb y se guarda en kg', (tester) async {
      preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
      await abrir(tester);
      await tester.enterText(campo(0, peso: true), '110');
      await tester.pumpAndSettle();
      expect(enBd()?.ejercicios.single.series.first.pesoKg, 49.9);
      // El campo conserva lo escrito.
      expect(find.widgetWithText(TextField, '110'), findsOneWidget);
    });

    testWidgets('Añadir serie copia la última y se desactiva con 10', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.text('Añadir serie'));
      await tester.pumpAndSettle();
      expect(casillas(), findsNWidgets(5));
      expect(find.widgetWithText(TextField, '45,36'), findsNWidgets(5));
      for (var i = 0; i < 5; i++) {
        await tester.ensureVisible(find.text('Añadir serie'));
        await tester.tap(find.text('Añadir serie'));
        await tester.pumpAndSettle();
      }
      expect(casillas(), findsNWidgets(10));
      final boton = tester.widget<TextButton>(
        find.widgetWithText(TextButton, 'Añadir serie'),
      );
      expect(boton.onPressed, isNull);
    });

    testWidgets('solo se quitan las series sin hacer', (tester) async {
      await abrir(tester);
      await tester.tap(casillas().first);
      await tester.pumpAndSettle();
      expect(find.byTooltip('Quitar serie 1'), findsNothing);
      expect(find.byTooltip('Quitar serie 4'), findsOneWidget);
      await tester.tap(find.byTooltip('Quitar serie 4'));
      await tester.pumpAndSettle();
      expect(casillas(), findsNWidgets(3));
      expect(enBd()?.ejercicios.single.series, hasLength(3));
    });

    testWidgets('si falla el guardado avisa y la serie no queda hecha', (
      tester,
    ) async {
      await abrir(tester);
      entrenamientos.fallarGuardar = true;
      await tester.tap(casillas().first);
      await tester.pumpAndSettle();
      expect(
        find.text('No se pudo guardar. Inténtalo de nuevo.'),
        findsOneWidget,
      );
      expect(tester.widget<Checkbox>(casillas().first).value, isFalse);
    });
  });

  group('añadir y quitar ejercicios', () {
    const sentadilla = Ejercicio.predefinido(
      id: 2,
      tipo: EjercicioPredefinido.sentadilla,
    );

    testWidgets('Añadir ejercicio abre el selector y lo añade al final', (
      tester,
    ) async {
      await abrir(tester, alElegir: sentadilla);
      await tester.ensureVisible(find.text('Añadir ejercicio'));
      await tester.tap(find.text('Añadir ejercicio'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Elegir'));
      await tester.pumpAndSettle();
      expect(find.text('Sentadilla'), findsOneWidget);
      expect(find.byType(Checkbox), findsNWidgets(7));
    });

    testWidgets('en un día de descanso también se puede añadir', (
      tester,
    ) async {
      rutinas.rutina = null;
      await abrir(tester, alElegir: sentadilla);
      await tester.tap(find.text('Añadir ejercicio'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Elegir'));
      await tester.pumpAndSettle();
      expect(find.text('Sentadilla'), findsOneWidget);
    });

    testWidgets('volver del selector sin elegir no añade nada', (tester) async {
      await abrir(tester);
      await tester.ensureVisible(find.text('Añadir ejercicio'));
      await tester.tap(find.text('Añadir ejercicio'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Elegir'));
      await tester.pumpAndSettle();
      expect(find.byType(Checkbox), findsNWidgets(4));
      expect(entrenamientos.llamadasGuardar, isEmpty);
    });

    testWidgets('quitar un ejercicio sin series hechas no pregunta', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quitar ejercicio'));
      await tester.pumpAndSettle();
      expect(find.text('Press de banca'), findsNothing);
      expect(
        find.text('No hay ejercicios en este entrenamiento.'),
        findsOneWidget,
      );
    });

    testWidgets('quitar uno con series hechas pide confirmación', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.byType(Checkbox).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quitar ejercicio'));
      await tester.pumpAndSettle();
      expect(
        find.text('¿Quitar «Press de banca» y sus series hechas?'),
        findsOneWidget,
      );
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(find.text('Press de banca'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quitar ejercicio'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quitar'));
      await tester.pumpAndSettle();
      expect(find.text('Press de banca'), findsNothing);
    });

    testWidgets('Añadir ejercicio se desactiva con 20', (tester) async {
      entrenamientos.guardados[aTextoIso(jueves)] = Entrenamiento(
        dia: jueves,
        ejercicios: List.filled(
          20,
          const EjercicioRealizado(ejercicio: banca, series: [Serie(reps: 8)]),
        ),
      );
      await abrir(tester);
      await tester.scrollUntilVisible(
        find.text('Añadir ejercicio'),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      final boton = tester.widget<FilledButton>(
        find.ancestor(
          of: find.text('Añadir ejercicio'),
          matching: find.byWidgetPredicate((w) => w is FilledButton),
        ),
      );
      expect(boton.onPressed, isNull);
    });
  });

  group('la última vez', () {
    void historial(List<Serie> series) =>
        entrenamientos.guardados['2026-01-12'] = Entrenamiento(
          dia: DateTime(2026, 1, 12),
          ejercicios: [EjercicioRealizado(ejercicio: banca, series: series)],
        );

    const tresSeries = [
      Serie(pesoKg: 60, reps: 8, hecha: true),
      Serie(pesoKg: 60, reps: 8, hecha: true),
      Serie(pesoKg: 50, reps: 10),
      Serie(pesoKg: 57.5, reps: 7, hecha: true),
    ];

    testWidgets('una línea con la fecha y las series hechas', (tester) async {
      historial(tresSeries);
      await abrir(tester);
      expect(
        find.text(
          'La última vez (12 ene): 60 kg × 8 · 60 kg × 8 · 57,5 kg × 7',
        ),
        findsOneWidget,
      );
    });

    testWidgets('en inglés y en lb', (tester) async {
      historial(const [Serie(pesoKg: 45.36, reps: 8, hecha: true)]);
      preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
      await abrir(tester, locale: const Locale('en'));
      expect(find.text('Last time (Jan 12): 100 lb × 8'), findsOneWidget);
    });

    testWidgets('las series con peso 0 muestran solo las repeticiones', (
      tester,
    ) async {
      historial(const [
        Serie(pesoKg: 0, reps: 12, hecha: true),
        Serie(pesoKg: 10, reps: 8, hecha: true),
      ]);
      await abrir(tester);
      expect(
        find.text('La última vez (12 ene): × 12 · 10 kg × 8'),
        findsOneWidget,
      );
    });

    testWidgets('sin última vez no hay línea', (tester) async {
      await abrir(tester);
      expect(find.textContaining('La última vez'), findsNothing);
    });
  });

  group('asistencia', () {
    testWidgets('abre la asistencia con el día mostrado y vuelve a él', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.byTooltip('Día anterior'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Asistencia'));
      await tester.pumpAndSettle();
      expect(argumentoAsistencia, DateTime(2026, 1, 21));

      await tester.tap(find.text('Volver sin día'));
      await tester.pumpAndSettle();
      expect(find.text('miércoles 21 de enero'), findsOneWidget);

      await tester.tap(find.byTooltip('Asistencia'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Volver con el 14'));
      await tester.pumpAndSettle();
      expect(find.text('miércoles 14 de enero'), findsOneWidget);
    });

    testWidgets('el botón Cuerpo abre su pantalla', (tester) async {
      await abrir(tester);
      await tester.tap(find.byTooltip('Cuerpo'));
      await tester.pumpAndSettle();
      expect(find.text('Pantalla Cuerpo'), findsOneWidget);
    });

    testWidgets('los botones tienen su nombre en inglés', (tester) async {
      await abrir(tester, locale: const Locale('en'));
      expect(find.byTooltip('Attendance'), findsOneWidget);
      expect(find.byTooltip('Body'), findsOneWidget);
    });
  });

  group('progreso y récords (spec 007)', () {
    void miercoles() => entrenamientos.guardados['2026-01-21'] = Entrenamiento(
      dia: DateTime(2026, 1, 21),
      ejercicios: const [
        EjercicioRealizado(
          ejercicio: banca,
          series: [Serie(pesoKg: 60, reps: 8, hecha: true)],
        ),
      ],
    );

    testWidgets('tocar el nombre abre el progreso y al volver sigue el día', (
      tester,
    ) async {
      miercoles();
      await abrir(tester);
      await tester.tap(find.byTooltip('Día anterior'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Press de banca'));
      await tester.pumpAndSettle();
      expect(argumentoProgreso, banca);

      await tester.tap(find.text('Volver del progreso'));
      await tester.pumpAndSettle();
      expect(find.text('miércoles 21 de enero'), findsOneWidget);
    });

    testWidgets('Ver progreso en el menú del ejercicio', (tester) async {
      await abrir(tester);
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      expect(find.text('Quitar ejercicio'), findsOneWidget);
      await tester.tap(find.text('Ver progreso'));
      await tester.pumpAndSettle();
      expect(argumentoProgreso, banca);
    });

    testWidgets('el nombre tiene una zona táctil de al menos 48', (
      tester,
    ) async {
      await abrir(tester);
      final zona = find.ancestor(
        of: find.text('Press de banca'),
        matching: find.byType(InkWell),
      );
      expect(tester.getSize(zona.first).height, greaterThanOrEqualTo(48));
    });

    testWidgets('la serie que bate el récord lleva el distintivo', (
      tester,
    ) async {
      miercoles();
      await abrir(tester);
      expect(find.byTooltip('Récord'), findsNothing);

      // 45,36 kg × 8 no supera a 60 kg × 8.
      await tester.tap(find.byType(Checkbox).at(0));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Récord'), findsNothing);

      await tester.enterText(find.byType(TextField).at(2), '70');
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Checkbox).at(1));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Récord'), findsOneWidget);
      expect(find.bySemanticsLabel('Récord'), findsOneWidget);

      await tester.tap(find.byType(Checkbox).at(1));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Récord'), findsNothing);
    });

    testWidgets('en un día pasado superado no hay distintivo', (tester) async {
      miercoles();
      entrenamientos.guardados['2026-01-22'] = Entrenamiento(
        dia: jueves,
        ejercicios: const [
          EjercicioRealizado(
            ejercicio: banca,
            series: [Serie(pesoKg: 80, reps: 8, hecha: true)],
          ),
        ],
      );
      await abrir(tester);
      expect(find.byTooltip('Récord'), findsOneWidget);
      await tester.tap(find.byTooltip('Día anterior'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Récord'), findsNothing);
    });

    testWidgets('en inglés', (tester) async {
      entrenamientos.guardados['2026-01-22'] = Entrenamiento(
        dia: jueves,
        ejercicios: const [
          EjercicioRealizado(
            ejercicio: banca,
            series: [Serie(pesoKg: 80, reps: 8, hecha: true)],
          ),
        ],
      );
      await abrir(tester, locale: const Locale('en'));
      expect(find.byTooltip('Record'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      expect(find.text('View progress'), findsOneWidget);
    });

    testWidgets('si fallan las sesiones, sin distintivos y se sigue marcando', (
      tester,
    ) async {
      entrenamientos.fallarSesiones = true;
      await abrir(tester);
      await tester.tap(find.byType(Checkbox).at(0));
      await tester.pumpAndSettle();
      expect(find.text('Entrenado'), findsOneWidget);
      expect(find.byTooltip('Récord'), findsNothing);
    });
  });
}
