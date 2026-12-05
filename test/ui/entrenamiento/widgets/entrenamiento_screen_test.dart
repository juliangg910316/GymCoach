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

  setUp(() {
    rutinas = FakeRutinaRepository(rutina);
    entrenamientos = FakeEntrenamientoRepository();
    preferencias = FakePreferenciasRepository();
  });

  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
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
}
