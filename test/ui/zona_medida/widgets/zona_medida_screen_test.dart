import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/medida.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/models/zona_medida.dart';
import 'package:gym_coach/ui/zona_medida/view_model/zona_medida_cubit.dart';
import 'package:gym_coach/ui/zona_medida/widgets/zona_medida_screen.dart';

import '../../../fakes/fake_medida_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  // Ejemplo de la spec: hoy, jueves 22 de enero de 2026. Medidas en cm.
  DateTime ahora() => DateTime(2026, 1, 22, 8);
  DateTime ene(int d) => DateTime(2026, 1, d);
  Medida m(ZonaMedida zona, int d, double cm) =>
      Medida(zona: zona, dia: ene(d), valorCm: cm);
  final ejemplo = [
    m(ZonaMedida.cintura, 5, 86),
    m(ZonaMedida.pecho, 5, 100),
    m(ZonaMedida.cintura, 19, 85.2),
    m(ZonaMedida.brazoDerecho, 22, 36.5),
    m(ZonaMedida.cintura, 22, 84.5),
    m(ZonaMedida.pecho, 22, 101),
  ];

  late FakeMedidaRepository medidas;
  late FakePreferenciasRepository preferencias;

  setUp(() {
    medidas = FakeMedidaRepository(ejemplo);
    preferencias = FakePreferenciasRepository(const Preferencias());
  });

  /// Abre el detalle de [zona] encima de una pantalla de partida, para
  /// poder comprobar que se cierra.
  Future<void> abrir(
    WidgetTester tester, {
    ZonaMedida zona = ZonaMedida.cintura,
    Locale locale = const Locale('es'),
  }) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      appDePrueba(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BlocProvider(
                    create: (_) => ZonaMedidaCubit(
                      medidaRepository: medidas,
                      preferenciasRepository: preferencias,
                      ahora: ahora,
                    )..cargar(zona),
                    child: const ZonaMedidaScreen(),
                  ),
                ),
              ),
              child: const Text('Pantalla de partida'),
            ),
          ),
        ),
        locale: locale,
      ),
    );
    await tester.tap(find.text('Pantalla de partida'));
    await tester.pumpAndSettle();
  }

  Finder fila(String texto) => find.widgetWithText(ListTile, texto);

  group('gráfica e historial', () {
    testWidgets('título, gráfica e historial con las diferencias', (
      tester,
    ) async {
      await abrir(tester);
      expect(find.widgetWithText(AppBar, 'Cintura'), findsOneWidget);
      expect(find.byType(LineChart), findsOneWidget);
      expect(
        find.descendant(of: fila('22 ene'), matching: find.text('84,5 cm')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: fila('22 ene'), matching: find.text('−0,7 cm')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: fila('19 ene'), matching: find.text('−0,8 cm')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: fila('5 ene'), matching: find.text('86 cm')),
        findsOneWidget,
      );
      expect(tester.widget<ListTile>(fila('5 ene')).subtitle, isNull);
      // Más reciente primero.
      final fechas = tester
          .widgetList<ListTile>(find.byType(ListTile))
          .map((t) => (t.title! as Text).data)
          .toList();
      expect(fechas, ['22 ene', '19 ene', '5 ene']);
    });

    testWidgets('los periodos mantienen la gráfica con 3 medidas', (
      tester,
    ) async {
      await abrir(tester);
      for (final periodo in ['30 días', '90 días', 'Todo']) {
        await tester.tap(find.text(periodo));
        await tester.pumpAndSettle();
        expect(find.byType(LineChart), findsOneWidget);
      }
    });

    testWidgets('con una sola medida: mensaje en lugar de gráfica', (
      tester,
    ) async {
      await abrir(tester, zona: ZonaMedida.brazoDerecho);
      expect(find.widgetWithText(AppBar, 'Brazo derecho'), findsOneWidget);
      expect(find.byType(LineChart), findsNothing);
      expect(
        find.text(
          'Registra al menos 2 medidas en este periodo para ver la gráfica.',
        ),
        findsOneWidget,
      );
      expect(fila('22 ene'), findsOneWidget);
    });

    testWidgets('en pulgadas y en inglés', (tester) async {
      preferencias.preferencias = const Preferencias(
        unidadMedida: UnidadMedida.inch,
      );
      await abrir(tester, locale: const Locale('en'));
      expect(find.widgetWithText(AppBar, 'Waist'), findsOneWidget);
      expect(find.text('33.3 in'), findsOneWidget);
      expect(find.text('−0.3 in'), findsWidgets);
    });

    testWidgets('error de carga con Reintentar', (tester) async {
      medidas.fallarListar = true;
      await abrir(tester);
      expect(find.text('No se pudieron cargar los datos.'), findsOneWidget);
      medidas.fallarListar = false;
      await tester.tap(find.text('Reintentar'));
      await tester.pumpAndSettle();
      expect(find.byType(LineChart), findsOneWidget);
    });
  });

  group('editar y borrar', () {
    Finder dialogo() => find.byType(AlertDialog);
    Finder enDialogo(String texto) =>
        find.descendant(of: dialogo(), matching: find.text(texto));

    Future<void> elegirDia(WidgetTester tester, String desde, int dia) async {
      await tester.tap(enDialogo(desde));
      await tester.pumpAndSettle();
      final calendario = tester.widget<DatePickerDialog>(
        find.byType(DatePickerDialog),
      );
      expect(calendario.lastDate, ene(22));
      await tester.tap(find.text('$dia'));
      await tester.tap(
        find
            .descendant(
              of: find.byType(DatePickerDialog),
              matching: find.byType(TextButton),
            )
            .last,
      );
      await tester.pumpAndSettle();
    }

    Future<void> escribirYGuardar(WidgetTester tester, String valor) async {
      await tester.enterText(
        find.descendant(of: dialogo(), matching: find.byType(TextField)),
        valor,
      );
      await tester.tap(enDialogo('Guardar'));
      await tester.pumpAndSettle();
    }

    testWidgets('editar el valor', (tester) async {
      await abrir(tester);
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      expect(enDialogo('Editar medida'), findsOneWidget);
      expect(enDialogo('Cintura'), findsOneWidget);
      expect(enDialogo('84,5'), findsOneWidget);
      await escribirYGuardar(tester, '84');
      expect(dialogo(), findsNothing);
      expect(
        medidas.guardadas[('2026-01-22', ZonaMedida.cintura)]?.valorCm,
        84,
      );
      expect(
        find.descendant(of: fila('22 ene'), matching: find.text('84 cm')),
        findsOneWidget,
      );
    });

    testWidgets('error de rango; no guarda', (tester) async {
      await abrir(tester);
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '4,9');
      expect(enDialogo('Entre 5 y 300 cm'), findsOneWidget);
      expect(
        medidas.guardadas[('2026-01-22', ZonaMedida.cintura)]?.valorCm,
        84.5,
      );
    });

    testWidgets('cambiar la fecha a un día libre', (tester) async {
      await abrir(tester);
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      await elegirDia(tester, '22 ene', 20);
      expect(enDialogo('20 ene'), findsOneWidget);
      await escribirYGuardar(tester, '84,5');
      expect(find.text('¿Sustituirlas?'), findsNothing);
      final fechas = tester
          .widgetList<ListTile>(find.byType(ListTile))
          .map((t) => (t.title! as Text).data)
          .toList();
      expect(fechas, ['20 ene', '19 ene', '5 ene']);
    });

    testWidgets('mover a un día con medida pide sustituir', (tester) async {
      await abrir(tester);
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      await elegirDia(tester, '22 ene', 19);
      await escribirYGuardar(tester, '85');
      const pregunta = 'Ya hay medidas del 19 ene en: Cintura. ¿Sustituirlas?';
      expect(find.text(pregunta), findsOneWidget);
      await tester.tap(find.text('Cancelar').last);
      await tester.pumpAndSettle();
      expect(enDialogo('85'), findsOneWidget);
      await tester.tap(enDialogo('Guardar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sustituir'));
      await tester.pumpAndSettle();
      expect(dialogo(), findsNothing);
      final cintura = [
        for (final x in medidas.guardadas.values)
          if (x.zona == ZonaMedida.cintura) x,
      ];
      expect(cintura.toSet(), {
        m(ZonaMedida.cintura, 5, 86),
        m(ZonaMedida.cintura, 19, 85),
      });
    });

    testWidgets('guardar sin cambiar el día no pide sustituir', (tester) async {
      await abrir(tester);
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '84,5');
      expect(dialogo(), findsNothing);
    });

    testWidgets('borrar con confirmación', (tester) async {
      await abrir(tester);
      await tester.tap(fila('19 ene'));
      await tester.pumpAndSettle();
      await tester.tap(enDialogo('Borrar'));
      await tester.pumpAndSettle();
      expect(
        find.text('¿Borrar la medida de Cintura del 19 ene?'),
        findsOneWidget,
      );
      // Cancelar no borra.
      await tester.tap(find.text('Cancelar').last);
      await tester.pumpAndSettle();
      expect(medidas.guardadas, hasLength(6));
      await tester.tap(enDialogo('Borrar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Borrar').last);
      await tester.pumpAndSettle();
      expect(dialogo(), findsNothing);
      expect(medidas.guardadas, hasLength(5));
      expect(fila('19 ene'), findsNothing);
    });

    testWidgets('borrar la última medida de la zona cierra el detalle', (
      tester,
    ) async {
      await abrir(tester, zona: ZonaMedida.brazoDerecho);
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      await tester.tap(enDialogo('Borrar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Borrar').last);
      await tester.pumpAndSettle();
      expect(find.text('Pantalla de partida'), findsOneWidget);
      expect(find.byType(ZonaMedidaScreen), findsNothing);
    });

    testWidgets('si falla el guardado: aviso y vuelve con lo escrito', (
      tester,
    ) async {
      await abrir(tester);
      medidas.fallarGuardar = true;
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '83');
      expect(
        find.text('No se pudo guardar. Inténtalo de nuevo.'),
        findsOneWidget,
      );
      expect(enDialogo('83'), findsOneWidget);
    });

    testWidgets('si falla el borrado: aviso y vuelve a abrirse', (
      tester,
    ) async {
      await abrir(tester);
      medidas.fallarBorrar = true;
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      await tester.tap(enDialogo('Borrar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Borrar').last);
      await tester.pumpAndSettle();
      expect(
        find.text('No se pudo guardar. Inténtalo de nuevo.'),
        findsOneWidget,
      );
      expect(enDialogo('Editar medida'), findsOneWidget);
      expect(enDialogo('84,5'), findsOneWidget);
      expect(medidas.guardadas, hasLength(6));
    });

    testWidgets('con el teclado abierto no se desborda', (tester) async {
      await abrir(tester);
      await tester.tap(fila('22 ene'));
      await tester.pumpAndSettle();
      tester.view
        ..physicalSize = const Size(1080, 1800)
        ..viewInsets = const FakeViewPadding(bottom: 900);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '400');
      expect(enDialogo('Entre 5 y 300 cm'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
