import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/registro_peso.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/ui/peso/view_model/peso_cubit.dart';
import 'package:gym_coach/ui/cuerpo/widgets/cuerpo_screen.dart';
import 'package:gym_coach/ui/medidas/view_model/medidas_cubit.dart';

import '../../../fakes/fake_medida_repository.dart';
import '../../../fakes/fake_peso_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  // Ejemplo de la spec: hoy, jueves 22 de enero de 2026; objetivo 75 kg.
  DateTime ahora() => DateTime(2026, 1, 22, 8);
  DateTime ene(int d) => DateTime(2026, 1, d);
  final registros = [
    RegistroPeso(dia: DateTime(2025, 12, 20), pesoKg: 81),
    RegistroPeso(dia: ene(1), pesoKg: 80),
    RegistroPeso(dia: ene(8), pesoKg: 79.4),
    RegistroPeso(dia: ene(15), pesoKg: 79),
    RegistroPeso(dia: ene(20), pesoKg: 78.6),
    RegistroPeso(dia: ene(22), pesoKg: 78.2),
  ];

  late FakePesoRepository pesos;
  late FakePreferenciasRepository preferencias;

  setUp(() {
    pesos = FakePesoRepository(registros);
    preferencias = FakePreferenciasRepository(
      const Preferencias(pesoObjetivoKg: 75),
    );
  });

  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
  }) async {
    // Alta para que la lista entera quepa en pantalla.
    tester.view.physicalSize = const Size(1080, 6000);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      appDePrueba(
        // La pestaña Peso dentro de la pantalla Cuerpo (spec 006).
        MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => PesoCubit(
                pesoRepository: pesos,
                preferenciasRepository: preferencias,
                ahora: ahora,
              )..cargar(),
            ),
            BlocProvider(
              create: (_) => MedidasCubit(
                medidaRepository: FakeMedidaRepository(),
                preferenciasRepository: preferencias,
                ahora: ahora,
              )..cargar(),
            ),
          ],
          child: const CuerpoScreen(),
        ),
        locale: locale,
      ),
    );
    await tester.pumpAndSettle();
  }

  group('pantalla', () {
    testWidgets('resumen, gráfica y lista (es)', (tester) async {
      await abrir(tester);
      expect(find.text('Cuerpo'), findsOneWidget);
      expect(find.text('78,2 kg · 22 ene'), findsOneWidget);
      expect(find.text('−0,8 kg en 7 días'), findsOneWidget);
      expect(find.text('−2,8 kg en 30 días'), findsOneWidget);
      expect(find.text('A 3,2 kg del objetivo (75 kg)'), findsOneWidget);
      expect(find.byType(LineChart), findsOneWidget);
      // Lista: fecha, peso y diferencia con el anterior.
      expect(find.widgetWithText(ListTile, '20 dic'), findsOneWidget);
      expect(find.widgetWithText(ListTile, '81 kg'), findsOneWidget);
      expect(find.text('−0,4 kg'), findsNWidgets(3));
      expect(find.text('−0,6 kg'), findsOneWidget);
      expect(find.text('−1 kg'), findsOneWidget);
    });

    testWidgets('periodos de la gráfica', (tester) async {
      await abrir(tester);
      for (final periodo in ['30 días', '90 días', 'Todo']) {
        await tester.tap(find.text(periodo));
        await tester.pumpAndSettle();
        expect(find.byType(LineChart), findsOneWidget);
      }
    });

    testWidgets('con un registro en el periodo, mensaje en lugar de gráfica', (
      tester,
    ) async {
      pesos.guardados.clear();
      await pesos.guardar(RegistroPeso(dia: ene(22), pesoKg: 78.2));
      await abrir(tester);
      expect(find.byType(LineChart), findsNothing);
      expect(
        find.text(
          'Registra al menos 2 pesos en este periodo para ver la gráfica.',
        ),
        findsOneWidget,
      );
      expect(find.textContaining('en 7 días'), findsNothing);
    });

    testWidgets('objetivo alcanzado y sin objetivo', (tester) async {
      preferencias.preferencias = const Preferencias(pesoObjetivoKg: 78.2);
      await abrir(tester);
      expect(find.text('Objetivo alcanzado'), findsOneWidget);
    });

    testWidgets('sin registros: mensaje y objetivo', (tester) async {
      pesos.guardados.clear();
      await abrir(tester);
      expect(
        find.text(
          'Aún no has registrado tu peso. Toca Añadir peso para empezar.',
        ),
        findsOneWidget,
      );
      expect(find.text('Objetivo: 75 kg'), findsOneWidget);
      expect(find.text('Añadir peso'), findsOneWidget);
    });

    testWidgets('error de carga con Reintentar', (tester) async {
      pesos.fallarListar = true;
      await abrir(tester);
      expect(find.text('Reintentar'), findsOneWidget);
      pesos.fallarListar = false;
      await tester.tap(find.text('Reintentar'));
      await tester.pumpAndSettle();
      expect(find.text('78,2 kg · 22 ene'), findsOneWidget);
    });

    testWidgets('en lb', (tester) async {
      preferencias.preferencias = const Preferencias(
        unidadPeso: UnidadPeso.lb,
        pesoObjetivoKg: 75,
      );
      await abrir(tester);
      expect(find.text('172,4 lb · 22 ene'), findsOneWidget);
      expect(find.text('−1,8 lb en 7 días'), findsOneWidget);
      expect(find.text('A 7,1 lb del objetivo (165,3 lb)'), findsOneWidget);
    });

    testWidgets('en inglés', (tester) async {
      await abrir(tester, locale: const Locale('en'));
      expect(find.text('Body'), findsOneWidget);
      expect(find.text('78.2 kg · Jan 22'), findsOneWidget);
      expect(find.text('−0.8 kg in 7 days'), findsOneWidget);
      expect(find.text('3.2 kg to goal (75 kg)'), findsOneWidget);
      expect(find.text('Add weight'), findsOneWidget);
    });
  });

  group('añadir, editar y borrar', () {
    Finder dialogo() => find.byType(AlertDialog);
    Finder enDialogo(String texto) =>
        find.descendant(of: dialogo(), matching: find.text(texto));

    Future<void> escribirYGuardar(WidgetTester tester, String peso) async {
      await tester.enterText(
        find.descendant(of: dialogo(), matching: find.byType(TextField)),
        peso,
      );
      await tester.tap(enDialogo('Guardar'));
      await tester.pumpAndSettle();
    }

    testWidgets('el peso de hoy en 3 toques más escribir (RNF-3)', (
      tester,
    ) async {
      pesos.guardados.clear();
      await abrir(tester);
      await tester.tap(find.text('Añadir peso')); // 1
      await tester.pumpAndSettle();
      expect(enDialogo('Añadir peso'), findsOneWidget);
      expect(enDialogo('22 ene'), findsOneWidget);
      await escribirYGuardar(tester, '78,2'); // 2 (escribir) y 3
      expect(dialogo(), findsNothing);
      expect(find.text('78,2 kg · 22 ene'), findsOneWidget);
      expect(pesos.guardados.values.single.pesoKg, 78.2);
    });

    testWidgets('error de rango junto al campo; no guarda', (tester) async {
      await abrir(tester);
      await tester.tap(find.text('Añadir peso'));
      await tester.pumpAndSettle();
      for (final texto in ['400', '78,25', '']) {
        await escribirYGuardar(tester, texto);
        expect(enDialogo('Entre 20 y 300 kg'), findsOneWidget);
      }
      expect(pesos.guardados, hasLength(6));
    });

    testWidgets('error de rango en lb', (tester) async {
      preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
      await abrir(tester);
      await tester.tap(find.text('Añadir peso'));
      await tester.pumpAndSettle();
      expect(enDialogo('lb'), findsOneWidget);
      await escribirYGuardar(tester, '44');
      expect(enDialogo('Entre 44,1 y 661,4 lb'), findsOneWidget);
      await escribirYGuardar(tester, '165');
      expect(pesos.guardados['2026-01-22']?.pesoKg, isNot(74.84));
      // Hoy ya tenía peso: pide sustituir.
      await tester.tap(find.text('Sustituir'));
      await tester.pumpAndSettle();
      expect(pesos.guardados['2026-01-22']?.pesoKg, 74.84);
    });

    testWidgets('sustituir un día con peso: cancelar y aceptar', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.text('Añadir peso'));
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '77,9');
      expect(
        find.text('Ya hay un peso del 22 ene. ¿Sustituirlo?'),
        findsOneWidget,
      );
      await tester.tap(find.text('Cancelar').last);
      await tester.pumpAndSettle();
      // El formulario sigue abierto con lo escrito.
      expect(enDialogo('77,9'), findsOneWidget);
      expect(pesos.guardados['2026-01-22']?.pesoKg, 78.2);

      await tester.tap(enDialogo('Guardar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sustituir'));
      await tester.pumpAndSettle();
      expect(dialogo(), findsNothing);
      expect(find.text('77,9 kg · 22 ene'), findsOneWidget);
    });

    testWidgets('editar un registro cambiando la fecha y el peso', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.widgetWithText(ListTile, '15 ene'));
      await tester.pumpAndSettle();
      expect(enDialogo('Editar peso'), findsOneWidget);
      expect(enDialogo('79'), findsOneWidget);

      await tester.tap(enDialogo('15 ene'));
      await tester.pumpAndSettle();
      final calendario = tester.widget<DatePickerDialog>(
        find.byType(DatePickerDialog),
      );
      expect(calendario.lastDate, ene(22));
      await tester.tap(find.text('14'));
      await tester.tap(
        find
            .descendant(
              of: find.byType(DatePickerDialog),
              matching: find.byType(TextButton),
            )
            .last,
      );
      await tester.pumpAndSettle();
      expect(enDialogo('14 ene'), findsOneWidget);

      await escribirYGuardar(tester, '79,1');
      expect(dialogo(), findsNothing);
      expect(pesos.guardados.containsKey('2026-01-15'), isFalse);
      expect(pesos.guardados['2026-01-14']?.pesoKg, 79.1);
    });

    testWidgets('editar sin cambiar la fecha no pide sustituir', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.widgetWithText(ListTile, '22 ene'));
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '78');
      expect(find.text('Sustituir'), findsNothing);
      expect(pesos.guardados['2026-01-22']?.pesoKg, 78);
    });

    testWidgets('con el teclado abierto, el diálogo no se desborda al editar', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.widgetWithText(ListTile, '22 ene'));
      await tester.pumpAndSettle();
      // Sube el teclado en un móvil bajo: ocupa media pantalla.
      tester.view
        ..physicalSize = const Size(1080, 1800)
        ..viewInsets = const FakeViewPadding(bottom: 900);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '400');
      expect(enDialogo('Entre 20 y 300 kg'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('con el teclado abierto, el diálogo no se desborda al añadir', (
      tester,
    ) async {
      await abrir(tester);
      await tester.tap(find.text('Añadir peso'));
      await tester.pumpAndSettle();
      // Sube el teclado en un móvil bajo: ocupa media pantalla.
      tester.view
        ..physicalSize = const Size(1080, 1800)
        ..viewInsets = const FakeViewPadding(bottom: 900);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '400');
      expect(enDialogo('Entre 20 y 300 kg'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('borrar con confirmación', (tester) async {
      await abrir(tester);
      await tester.tap(find.widgetWithText(ListTile, '20 ene'));
      await tester.pumpAndSettle();
      await tester.tap(enDialogo('Borrar'));
      await tester.pumpAndSettle();
      expect(find.text('¿Borrar el peso del 20 ene?'), findsOneWidget);
      await tester.tap(find.text('Borrar').last);
      await tester.pumpAndSettle();
      expect(dialogo(), findsNothing);
      expect(find.widgetWithText(ListTile, '20 ene'), findsNothing);
      expect(pesos.guardados, hasLength(5));
    });

    testWidgets('si falla el borrado, aviso y el diálogo vuelve a abrirse', (
      tester,
    ) async {
      await abrir(tester);
      pesos.fallarBorrar = true;
      await tester.tap(find.widgetWithText(ListTile, '20 ene'));
      await tester.pumpAndSettle();
      await tester.tap(enDialogo('Borrar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Borrar').last);
      await tester.pumpAndSettle();
      expect(
        find.text('No se pudo guardar. Inténtalo de nuevo.'),
        findsOneWidget,
      );
      expect(enDialogo('Editar peso'), findsOneWidget);
      expect(enDialogo('78,6'), findsOneWidget);
      expect(pesos.guardados, hasLength(6));
    });

    testWidgets('no se puede borrar al añadir', (tester) async {
      await abrir(tester);
      await tester.tap(find.text('Añadir peso'));
      await tester.pumpAndSettle();
      expect(enDialogo('Borrar'), findsNothing);
    });

    testWidgets(
      'si falla el guardado, aviso y el diálogo vuelve con lo escrito',
      (tester) async {
        pesos.guardados.remove('2026-01-22');
        await abrir(tester);
        pesos.fallarGuardar = true;
        await tester.tap(find.text('Añadir peso'));
        await tester.pumpAndSettle();
        await escribirYGuardar(tester, '77');
        expect(
          find.text('No se pudo guardar. Inténtalo de nuevo.'),
          findsOneWidget,
        );
        expect(enDialogo('77'), findsOneWidget);

        pesos.fallarGuardar = false;
        await tester.tap(enDialogo('Guardar'));
        await tester.pumpAndSettle();
        expect(dialogo(), findsNothing);
        expect(pesos.guardados['2026-01-22']?.pesoKg, 77);
      },
    );
  });

  group('peso objetivo', () {
    Finder dialogo() => find.byType(AlertDialog);
    Finder enDialogo(String texto) =>
        find.descendant(of: dialogo(), matching: find.text(texto));

    Future<void> abrirObjetivo(WidgetTester tester) async {
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Peso objetivo'));
      await tester.pumpAndSettle();
    }

    Future<void> escribirYGuardar(WidgetTester tester, String peso) async {
      await tester.enterText(
        find.descendant(of: dialogo(), matching: find.byType(TextField)),
        peso,
      );
      await tester.tap(enDialogo('Guardar'));
      await tester.pumpAndSettle();
    }

    testWidgets('fijar el objetivo', (tester) async {
      preferencias.preferencias = const Preferencias();
      await abrir(tester);
      expect(find.textContaining('del objetivo'), findsNothing);
      await abrirObjetivo(tester);
      expect(enDialogo('Peso objetivo'), findsOneWidget);
      expect(enDialogo('Quitar objetivo'), findsNothing);
      await escribirYGuardar(tester, '10');
      expect(enDialogo('Entre 20 y 300 kg'), findsOneWidget);
      await escribirYGuardar(tester, '75');
      expect(dialogo(), findsNothing);
      expect(find.text('A 3,2 kg del objetivo (75 kg)'), findsOneWidget);
      expect(preferencias.preferencias.pesoObjetivoKg, 75);
    });

    testWidgets('quitar con el botón, sin confirmación', (tester) async {
      await abrir(tester);
      await abrirObjetivo(tester);
      expect(enDialogo('75'), findsOneWidget);
      await tester.tap(enDialogo('Quitar objetivo'));
      await tester.pumpAndSettle();
      expect(dialogo(), findsNothing);
      expect(find.textContaining('del objetivo'), findsNothing);
      expect(preferencias.preferencias.pesoObjetivoKg, isNull);
    });

    testWidgets('quitar dejando el campo vacío', (tester) async {
      await abrir(tester);
      await abrirObjetivo(tester);
      await escribirYGuardar(tester, '');
      expect(dialogo(), findsNothing);
      expect(preferencias.preferencias.pesoObjetivoKg, isNull);
    });

    testWidgets('sin registros también se puede fijar', (tester) async {
      pesos.guardados.clear();
      preferencias.preferencias = const Preferencias();
      await abrir(tester);
      await abrirObjetivo(tester);
      await escribirYGuardar(tester, '80');
      expect(find.text('Objetivo: 80 kg'), findsOneWidget);
    });

    testWidgets('con el teclado abierto, no se desborda', (tester) async {
      await abrir(tester);
      await abrirObjetivo(tester);
      tester.view
        ..physicalSize = const Size(1080, 1800)
        ..viewInsets = const FakeViewPadding(bottom: 900);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
      await escribirYGuardar(tester, '10');
      expect(enDialogo('Entre 20 y 300 kg'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('si falla, aviso y el diálogo vuelve con lo escrito', (
      tester,
    ) async {
      await abrir(tester);
      preferencias.fallarGuardar = true;
      await abrirObjetivo(tester);
      await escribirYGuardar(tester, '72');
      expect(
        find.text('No se pudo guardar. Inténtalo de nuevo.'),
        findsOneWidget,
      );
      expect(enDialogo('72'), findsOneWidget);
      expect(preferencias.preferencias.pesoObjetivoKg, 75);
    });

    testWidgets('si falla al quitarlo, el diálogo vuelve con el objetivo', (
      tester,
    ) async {
      await abrir(tester);
      preferencias.fallarGuardar = true;
      await abrirObjetivo(tester);
      await tester.tap(enDialogo('Quitar objetivo'));
      await tester.pumpAndSettle();
      expect(
        find.text('No se pudo guardar. Inténtalo de nuevo.'),
        findsOneWidget,
      );
      expect(enDialogo('75'), findsOneWidget);
      expect(preferencias.preferencias.pesoObjetivoKg, 75);
    });

    testWidgets('en inglés', (tester) async {
      await abrir(tester, locale: const Locale('en'));
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Goal weight'));
      await tester.pumpAndSettle();
      expect(enDialogo('Goal weight'), findsOneWidget);
      expect(enDialogo('Remove goal'), findsOneWidget);
    });
  });
}
