import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/medida.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/registro_peso.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/models/zona_medida.dart';
import 'package:gym_coach/routing/route_names.dart';
import 'package:gym_coach/ui/cuerpo/widgets/cuerpo_screen.dart';
import 'package:gym_coach/ui/medidas/view_model/medidas_cubit.dart';
import 'package:gym_coach/ui/peso/view_model/peso_cubit.dart';

import '../../../fakes/fake_medida_repository.dart';
import '../../../fakes/fake_peso_repository.dart';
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

  /// Zonas abiertas desde la lista (ruta de prueba del detalle).
  late List<Object?> abiertas;

  setUp(() {
    medidas = FakeMedidaRepository(ejemplo);
    preferencias = FakePreferenciasRepository(const Preferencias());
    abiertas = [];
  });

  /// Abre la pantalla Cuerpo y pasa a la pestaña Medidas.
  Future<void> abrir(
    WidgetTester tester, {
    Locale locale = const Locale('es'),
  }) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      appDePrueba(
        MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => PesoCubit(
                pesoRepository: FakePesoRepository([
                  RegistroPeso(dia: ene(22), pesoKg: 78.2),
                ]),
                preferenciasRepository: preferencias,
                ahora: ahora,
              )..cargar(),
            ),
            BlocProvider(
              create: (_) => MedidasCubit(
                medidaRepository: medidas,
                preferenciasRepository: preferencias,
                ahora: ahora,
              )..cargar(),
            ),
          ],
          child: const CuerpoScreen(),
        ),
        locale: locale,
        onGenerateRoute: (settings) => switch (settings.name) {
          RouteNames.zonaMedida => MaterialPageRoute<void>(
            settings: settings,
            builder: (_) {
              abiertas.add(settings.arguments);
              return Scaffold(
                body: Builder(
                  builder: (context) => TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Detalle de zona'),
                  ),
                ),
              );
            },
          ),
          _ => null,
        },
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Tab).last);
    await tester.pumpAndSettle();
  }

  Finder fila(String zona) => find.widgetWithText(ListTile, zona);

  group('lista de zonas', () {
    testWidgets('el ejemplo, en el orden de las zonas (es)', (tester) async {
      await abrir(tester);
      final zonas = tester
          .widgetList<ListTile>(find.byType(ListTile))
          .map((t) => (t.title! as Text).data)
          .toList();
      expect(zonas, ['Pecho', 'Cintura', 'Brazo derecho']);
      expect(
        find.descendant(
          of: fila('Pecho'),
          matching: find.text('101 cm · 22 ene'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(of: fila('Pecho'), matching: find.text('+1 cm')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: fila('Cintura'),
          matching: find.text('84,5 cm · 22 ene'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: fila('Cintura'),
          matching: find.text('−0,7 cm · −1,5 cm desde 5 ene'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: fila('Brazo derecho'),
          matching: find.text('36,5 cm · 22 ene'),
        ),
        findsOneWidget,
      );
      // Brazo derecho, sin cambios: sin subtítulo.
      expect(tester.widget<ListTile>(fila('Brazo derecho')).subtitle, isNull);
    });

    testWidgets('en pulgadas', (tester) async {
      preferencias.preferencias = const Preferencias(
        unidadMedida: UnidadMedida.inch,
      );
      await abrir(tester);
      expect(find.text('33,3 in · 22 ene'), findsOneWidget);
      expect(find.text('−0,3 in · −0,6 in desde 5 ene'), findsOneWidget);
    });

    testWidgets('en inglés', (tester) async {
      await abrir(tester, locale: const Locale('en'));
      expect(fila('Waist'), findsOneWidget);
      expect(fila('Right arm'), findsOneWidget);
      expect(find.text('84.5 cm · Jan 22'), findsOneWidget);
      expect(find.text('−0.7 cm · −1.5 cm since Jan 5'), findsOneWidget);
    });

    testWidgets('tocar una zona abre su detalle y recarga al volver', (
      tester,
    ) async {
      await abrir(tester);
      final antes = medidas.llamadasListar;
      await tester.tap(fila('Cintura'));
      await tester.pumpAndSettle();
      expect(find.text('Detalle de zona'), findsOneWidget);
      expect(abiertas, [ZonaMedida.cintura]);
      await tester.tap(find.text('Detalle de zona'));
      await tester.pumpAndSettle();
      expect(medidas.llamadasListar, antes + 1);
    });

    testWidgets('sin medidas: mensaje', (tester) async {
      medidas.guardadas.clear();
      await abrir(tester);
      expect(
        find.text(
          'Aún no has registrado medidas. Toca Añadir medidas para empezar.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('error de carga con Reintentar; Peso sigue bien', (
      tester,
    ) async {
      medidas.fallarListar = true;
      await abrir(tester);
      expect(find.text('No se pudieron cargar los datos.'), findsOneWidget);
      medidas.fallarListar = false;
      await tester.tap(find.text('Reintentar'));
      await tester.pumpAndSettle();
      expect(fila('Cintura'), findsOneWidget);

      medidas.fallarListar = true;
      await tester.tap(find.byType(Tab).first);
      await tester.pumpAndSettle();
      expect(find.text('78,2 kg · 22 ene'), findsOneWidget);
    });
  });

  group('sesión de medidas', () {
    Finder enDialogo(Finder f) =>
        find.descendant(of: find.byType(Dialog), matching: f);
    Finder campo(String zona) =>
        enDialogo(find.widgetWithText(TextField, zona));
    Future<void> anadir(WidgetTester tester) async {
      await tester.tap(find.text('Añadir medidas'));
      await tester.pumpAndSettle();
    }

    Future<void> guardar(WidgetTester tester) async {
      await tester.tap(enDialogo(find.text('Guardar')));
      await tester.pumpAndSettle();
    }

    testWidgets('formulario: hoy, las 11 zonas en orden y la unidad', (
      tester,
    ) async {
      await abrir(tester);
      await anadir(tester);
      expect(enDialogo(find.text('Añadir medidas')), findsOneWidget);
      expect(enDialogo(find.text('22 ene')), findsOneWidget);
      expect(enDialogo(find.byType(TextField)), findsNWidgets(11));
      final etiquetas = tester
          .widgetList<TextField>(enDialogo(find.byType(TextField)))
          .map((t) => t.decoration?.labelText)
          .toList();
      expect(etiquetas.first, 'Cuello');
      expect(etiquetas[3], 'Cintura');
      expect(etiquetas.last, 'Gemelo');
      expect(enDialogo(find.text('cm')), findsWidgets);
    });

    testWidgets('sin ninguna escrita no guarda', (tester) async {
      await abrir(tester);
      await anadir(tester);
      await guardar(tester);
      expect(
        enDialogo(find.text('Escribe al menos una medida.')),
        findsOneWidget,
      );
      expect(medidas.guardadas, hasLength(6));
    });

    testWidgets('un campo no válido: error junto a él y no guarda nada', (
      tester,
    ) async {
      await abrir(tester);
      await anadir(tester);
      await tester.enterText(campo('Cuello'), '38');
      await tester.enterText(campo('Cintura'), '400');
      await guardar(tester);
      expect(enDialogo(find.text('Entre 5 y 300 cm')), findsOneWidget);
      expect(medidas.guardadas, hasLength(6));
      // Lo escrito se conserva.
      expect(enDialogo(find.text('38')), findsOneWidget);
    });

    testWidgets('en pulgadas, el error con los límites en in', (tester) async {
      preferencias.preferencias = const Preferencias(
        unidadMedida: UnidadMedida.inch,
      );
      medidas.guardadas.clear();
      await abrir(tester);
      await anadir(tester);
      await tester.enterText(campo('Cintura'), '1,9');
      await guardar(tester);
      expect(enDialogo(find.text('Entre 2 y 118,1 in')), findsOneWidget);
      await tester.enterText(campo('Cintura'), '33');
      await guardar(tester);
      expect(find.byType(Dialog), findsNothing);
      expect(
        medidas.guardadas[('2026-01-22', ZonaMedida.cintura)]?.valorCm,
        83.82,
      );
    });

    testWidgets('guarda 3 medidas de hoy (RNF-3) y actualiza la lista', (
      tester,
    ) async {
      medidas.guardadas.clear();
      await abrir(tester);
      await anadir(tester);
      await tester.enterText(campo('Cuello'), '38');
      await tester.enterText(campo('Pecho'), '101');
      await tester.enterText(campo('Cintura'), '84,5');
      await guardar(tester);
      expect(find.byType(Dialog), findsNothing);
      expect(medidas.guardadas.values.toSet(), {
        m(ZonaMedida.cuello, 22, 38),
        m(ZonaMedida.pecho, 22, 101),
        m(ZonaMedida.cintura, 22, 84.5),
      });
      expect(fila('Cuello'), findsOneWidget);
      expect(fila('Cintura'), findsOneWidget);
    });

    testWidgets('sustituir solo las zonas que ya tenían medida ese día', (
      tester,
    ) async {
      await abrir(tester);
      await anadir(tester);
      await tester.enterText(campo('Cintura'), '84');
      await tester.enterText(campo('Cuello'), '38');
      await guardar(tester);
      const pregunta = 'Ya hay medidas del 22 ene en: Cintura. ¿Sustituirlas?';
      expect(find.text(pregunta), findsOneWidget);

      // Cancelar: el formulario sigue abierto con lo escrito.
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(find.text(pregunta), findsNothing);
      expect(enDialogo(find.text('84')), findsOneWidget);
      expect(medidas.guardadas, hasLength(6));

      await guardar(tester);
      await tester.tap(find.text('Sustituir'));
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
      expect(
        medidas.guardadas[('2026-01-22', ZonaMedida.cintura)]?.valorCm,
        84,
      );
      expect(medidas.guardadas, hasLength(7));
      final zonas = tester
          .widgetList<ListTile>(find.byType(ListTile))
          .map((t) => (t.title! as Text).data)
          .toList();
      expect(zonas, ['Cuello', 'Pecho', 'Cintura', 'Brazo derecho']);
    });

    testWidgets('si falla el guardado: aviso y vuelve con lo escrito', (
      tester,
    ) async {
      await abrir(tester);
      medidas.fallarGuardar = true;
      await anadir(tester);
      await tester.enterText(campo('Cuello'), '38');
      await guardar(tester);
      // El aviso se ve sobre el formulario, que se ha vuelto a abrir.
      expect(
        enDialogo(find.text('No se pudo guardar. Inténtalo de nuevo.')),
        findsOneWidget,
      );
      expect(find.byType(Dialog), findsOneWidget);
      expect(enDialogo(find.text('38')), findsOneWidget);
      expect(medidas.guardadas, hasLength(6));
    });

    testWidgets('con el teclado abierto no se desborda', (tester) async {
      await abrir(tester);
      await anadir(tester);
      tester.view
        ..physicalSize = const Size(1080, 1800)
        ..viewInsets = const FakeViewPadding(bottom: 900);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
      await tester.enterText(campo('Cuello'), '400');
      await guardar(tester);
      expect(enDialogo(find.text('Entre 5 y 300 cm')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
