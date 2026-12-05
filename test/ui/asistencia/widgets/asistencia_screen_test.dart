import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/ui/asistencia/view_model/asistencia_cubit.dart';
import 'package:gym_coach/ui/asistencia/widgets/asistencia_screen.dart';

import '../../../fakes/fake_entrenamiento_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  // Ejemplo de la spec: rutina L-X-V desde el lunes 5 de enero de 2026;
  // hoy, jueves 22 de enero.
  DateTime ahora() => DateTime(2026, 1, 22, 18, 30);
  DateTime ene(int d) => DateTime(2026, 1, d);

  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  DiaRutina dia(int diaSemana) => DiaRutina(
    semana: 1,
    diaSemana: diaSemana,
    ejercicios: const [
      EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
    ],
  );
  final rutina = Rutina(
    id: 1,
    nombre: 'LXV',
    tipo: TipoRutina.semanal,
    fechaInicio: ene(5),
    dias: [dia(1), dia(3), dia(5)],
  );

  late FakeRutinaRepository rutinas;
  late FakeEntrenamientoRepository entrenamientos;

  void entrenar(DateTime d) =>
      entrenamientos.guardados[aTextoIso(d)] = Entrenamiento(
        dia: d,
        ejercicios: const [
          EjercicioRealizado(
            ejercicio: banca,
            series: [Serie(pesoKg: 60, reps: 8, hecha: true)],
          ),
        ],
      );

  setUp(() {
    rutinas = FakeRutinaRepository(rutina);
    entrenamientos = FakeEntrenamientoRepository();
    for (final d in [5, 7, 9, 12, 16, 17, 19, 21]) {
      entrenar(ene(d));
    }
  });

  /// Abre la asistencia desde una pantalla de prueba y devuelve una función
  /// que lee el resultado con el que se cerró.
  Future<Object? Function()> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    Object? resultado = 'sin cerrar';
    await tester.pumpWidget(
      appDePrueba(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                resultado = await Navigator.of(context).push(
                  MaterialPageRoute<DateTime>(
                    builder: (_) => BlocProvider(
                      create: (_) => AsistenciaCubit(
                        rutinaRepository: rutinas,
                        entrenamientoRepository: entrenamientos,
                        ahora: ahora,
                      )..cargar(mes: ene(22)),
                      child: const AsistenciaScreen(),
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
    return () => resultado;
  }

  IconButton boton(WidgetTester tester, String tooltip) => tester.widget(
    find.ancestor(
      of: find.byTooltip(tooltip),
      matching: find.byType(IconButton),
    ),
  );

  testWidgets('mes con sus marcas, leyenda y resumen (es)', (tester) async {
    await abrir(tester);
    expect(find.text('Asistencia'), findsOneWidget);
    expect(find.text('enero de 2026'), findsOneWidget);
    for (final inicial in ['L', 'M', 'X', 'J', 'V', 'S', 'D']) {
      expect(find.text(inicial), findsOneWidget);
    }
    expect(
      find.bySemanticsLabel('lunes 5 de enero: Entrenado'),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel('miércoles 14 de enero: Falta'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('sábado 17 de enero: Extra'), findsOneWidget);
    expect(
      find.bySemanticsLabel('viernes 23 de enero: Previsto'),
      findsOneWidget,
    );
    // Una marca por día y otra en la leyenda.
    expect(find.byIcon(Icons.cancel), findsNWidgets(2));
    expect(find.byIcon(Icons.add_circle), findsNWidgets(2));
    expect(find.byIcon(Icons.check_circle), findsNWidgets(8));
    for (final estado in ['Entrenado', 'Extra', 'Falta', 'Pendiente']) {
      expect(find.text(estado), findsOneWidget);
    }
    expect(find.text('Este mes: 88 % · 7 de 8 días'), findsOneWidget);
    expect(find.text('1 falta · 1 extra'), findsOneWidget);
    expect(find.text('Últimas 4 semanas: 88 %'), findsOneWidget);
    expect(find.text('Sin racha'), findsOneWidget);
  });

  testWidgets('hoy pendiente y racha de 2 semanas', (tester) async {
    entrenar(ene(14));
    entrenamientos.guardados.remove(aTextoIso(ene(21)));
    rutinas.rutina = rutina.copyWith(dias: [dia(1), dia(3), dia(4)]);
    await abrir(tester);
    expect(
      find.bySemanticsLabel('jueves 22 de enero: Pendiente'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.schedule), findsNWidgets(2));
  });

  testWidgets('cambiar de mes; el siguiente está desactivado en el de hoy', (
    tester,
  ) async {
    await abrir(tester);
    expect(boton(tester, 'Mes siguiente').onPressed, isNull);
    await tester.tap(find.byTooltip('Mes anterior'));
    await tester.pumpAndSettle();
    expect(find.text('diciembre de 2025'), findsOneWidget);
    expect(find.text('Este mes: sin días previstos'), findsOneWidget);
    expect(find.text('Últimas 4 semanas: 88 %'), findsOneWidget);
    expect(boton(tester, 'Mes siguiente').onPressed, isNotNull);
    await tester.tap(find.byTooltip('Mes siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('enero de 2026'), findsOneWidget);
  });

  testWidgets('tocar un día pasado lo devuelve; uno futuro no hace nada', (
    tester,
  ) async {
    final resultado = await abrir(tester);
    await tester.tap(find.text('23'));
    await tester.pumpAndSettle();
    expect(find.text('enero de 2026'), findsOneWidget);
    await tester.tap(find.text('14'));
    await tester.pumpAndSettle();
    expect(find.text('enero de 2026'), findsNothing);
    expect(resultado(), ene(14));
  });

  testWidgets('volver sin tocar un día devuelve null', (tester) async {
    final resultado = await abrir(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(resultado(), isNull);
  });

  testWidgets('racha en plural', (tester) async {
    entrenar(ene(14));
    await abrir(tester);
    expect(find.text('Racha: 2 semanas'), findsOneWidget);
    expect(find.text('Este mes: 100 % · 8 de 8 días'), findsOneWidget);
    expect(find.text('0 faltas · 1 extra'), findsOneWidget);
  });

  testWidgets('sin rutina ni entrenamientos: mensaje', (tester) async {
    rutinas.rutina = null;
    entrenamientos.guardados.clear();
    await abrir(tester);
    expect(
      find.text(
        'Aquí verás tu asistencia cuando crees una rutina o registres un '
        'entrenamiento.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('error de carga con Reintentar', (tester) async {
    entrenamientos.fallarDiasEntrenados = true;
    await abrir(tester);
    expect(find.text('Reintentar'), findsOneWidget);
    entrenamientos.fallarDiasEntrenados = false;
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('enero de 2026'), findsOneWidget);
  });

  testWidgets('en inglés', (tester) async {
    await abrir(tester, locale: const Locale('en'));
    expect(find.text('Attendance'), findsOneWidget);
    expect(find.text('January 2026'), findsOneWidget);
    expect(find.text('W'), findsOneWidget);
    expect(find.text('This month: 88% · 7 of 8 days'), findsOneWidget);
    expect(find.text('1 missed · 1 extra'), findsOneWidget);
    expect(find.text('Last 4 weeks: 88%'), findsOneWidget);
    expect(find.text('No streak'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Wednesday, January 14: Missed'),
      findsOneWidget,
    );
  });
}
