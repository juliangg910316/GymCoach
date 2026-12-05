import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/ui/rutina_form/view_model/rutina_form_cubit.dart';
import 'package:gym_coach/ui/rutina_form/widgets/rutina_form_screen.dart';

import '../../../fakes/fake_rutina_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  // Jueves 22 de enero de 2026.
  DateTime ahora() => DateTime(2026, 1, 22, 10);

  late FakeRutinaRepository repo;

  /// Abre el formulario encima de una pantalla de inicio, para comprobar
  /// que se cierra al guardar.
  Future<void> abrir(
    WidgetTester tester, {
    required bool editar,
    Locale locale = const Locale('es'),
  }) async {
    repo = FakeRutinaRepository(
      Rutina(
        id: 1,
        nombre: 'Fuerza',
        tipo: TipoRutina.mensual,
        fechaInicio: DateTime(2025, 12, 29),
      ),
    );
    await tester.pumpWidget(
      appDePrueba(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BlocProvider(
                    create: (_) =>
                        RutinaFormCubit(rutinaRepository: repo, ahora: ahora)
                          ..cargar(editar: editar),
                    child: RutinaFormScreen(editar: editar),
                  ),
                ),
              ),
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

  SegmentedButton<TipoRutina> tipo(WidgetTester tester) =>
      tester.widget(find.byType(SegmentedButton<TipoRutina>));

  testWidgets('nueva: valores por defecto', (tester) async {
    await abrir(tester, editar: false);
    expect(find.text('Nueva rutina'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      '',
    );
    expect(tipo(tester).selected, {TipoRutina.semanal});
    expect(tipo(tester).onSelectionChanged, isNotNull);
    expect(find.textContaining('19 de enero de 2026'), findsOneWidget);
  });

  testWidgets('nueva en pt: títulos y tipos traducidos', (tester) async {
    await abrir(tester, editar: false, locale: const Locale('pt'));
    expect(find.text('Nova rotina'), findsOneWidget);
    expect(find.text('Mensal (4 semanas)'), findsOneWidget);
    expect(find.text('Data de início'), findsOneWidget);
  });

  testWidgets('editar: datos actuales y tipo no editable', (tester) async {
    await abrir(tester, editar: true);
    expect(find.text('Editar rutina'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      'Fuerza',
    );
    expect(tipo(tester).selected, {TipoRutina.mensual});
    expect(tipo(tester).onSelectionChanged, isNull);
    expect(find.textContaining('29 de diciembre de 2025'), findsOneWidget);
  });

  testWidgets('errores de nombre', (tester) async {
    await abrir(tester, editar: false);
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Escribe un nombre'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'a' * 41);
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Máximo 40 caracteres'), findsOneWidget);
    expect(repo.rutina?.nombre, 'Fuerza');
  });

  testWidgets('guardar crea la rutina y cierra el formulario', (tester) async {
    await abrir(tester, editar: false);
    await tester.enterText(find.byType(TextField), 'Hipertrofia');
    await tester.tap(find.text('Mensual (4 semanas)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.byType(RutinaFormScreen), findsNothing);
    expect(repo.rutina?.nombre, 'Hipertrofia');
    expect(repo.rutina?.tipo, TipoRutina.mensual);
    expect(repo.rutina?.fechaInicio, DateTime(2026, 1, 19));
  });

  testWidgets('un error al guardar avisa y no cierra', (tester) async {
    await abrir(tester, editar: true);
    repo.fallarGuardar = true;
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.byType(RutinaFormScreen), findsOneWidget);
    expect(
      find.text('No se pudo guardar. Inténtalo de nuevo.'),
      findsOneWidget,
    );
  });

  testWidgets('el selector de fecha se abre en la fecha elegida', (
    tester,
  ) async {
    await abrir(tester, editar: false);
    await tester.tap(find.textContaining('19 de enero de 2026'));
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);
    final dialogo = tester.widget<DatePickerDialog>(
      find.byType(DatePickerDialog),
    );
    expect(dialogo.lastDate, DateTime(2026, 1, 26));
    expect(dialogo.selectableDayPredicate?.call(DateTime(2026, 1, 20)), false);
    expect(dialogo.selectableDayPredicate?.call(DateTime(2026, 1, 12)), true);
  });
}
