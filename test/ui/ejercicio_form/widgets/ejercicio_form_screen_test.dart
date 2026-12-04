import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/ui/ejercicio_form/view_model/ejercicio_form_cubit.dart';
import 'package:gym_coach/ui/ejercicio_form/widgets/ejercicio_form_screen.dart';

import '../../../fakes/fake_ejercicio_repository.dart';
import '../../../helpers/app_de_prueba.dart';

void main() {
  late FakeEjercicioRepository repo;

  setUp(() {
    repo = FakeEjercicioRepository([
      const Ejercicio.predefinido(id: 1, tipo: EjercicioPredefinido.pressBanca),
      const Ejercicio.propio(
        id: 10,
        nombre: 'Remo T',
        grupo: GrupoMuscular.espalda,
      ),
    ]);
  });

  /// Abre el formulario encima de una pantalla de inicio para poder
  /// comprobar que se cierra.
  Future<void> abrir(WidgetTester tester, {int? id}) async {
    await tester.pumpWidget(
      appDePrueba(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => BlocProvider(
                      create: (_) =>
                          EjercicioFormCubit(ejercicioRepository: repo)
                            ..cargar(id),
                      child: EjercicioFormScreen(id: id),
                    ),
                  ),
                ),
                child: const Text('INICIO'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('INICIO'));
    await tester.pumpAndSettle();
  }

  Future<void> elegirGrupo(WidgetTester tester, String grupo) async {
    await tester.tap(find.byType(DropdownButtonFormField<GrupoMuscular>));
    await tester.pumpAndSettle();
    await tester.tap(find.text(grupo).last);
    await tester.pumpAndSettle();
  }

  Future<void> guardar(WidgetTester tester) async {
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
  }

  testWidgets('nuevo: título, campos vacíos y sin botón Borrar', (
    tester,
  ) async {
    await abrir(tester);
    expect(find.text('Nuevo ejercicio'), findsOneWidget);
    expect(find.text('Nombre'), findsOneWidget);
    expect(find.text('Grupo muscular'), findsOneWidget);
    expect(find.text('Borrar'), findsNothing);
  });

  testWidgets('guardar vacío muestra los dos errores junto a los campos', (
    tester,
  ) async {
    await abrir(tester);
    await guardar(tester);
    expect(find.text('Escribe un nombre'), findsOneWidget);
    expect(find.text('Elige un grupo muscular'), findsOneWidget);
    expect(find.text('Nuevo ejercicio'), findsOneWidget);
  });

  testWidgets('nombre largo y nombre repetido', (tester) async {
    await abrir(tester);
    await elegirGrupo(tester, 'Pecho');
    await tester.enterText(find.byType(TextField), 'a' * 41);
    await guardar(tester);
    expect(find.text('Máximo 40 caracteres'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'press de BANCA');
    await guardar(tester);
    expect(find.text('Ya existe un ejercicio con ese nombre'), findsOneWidget);
  });

  testWidgets('guardar uno válido cierra el formulario', (tester) async {
    await abrir(tester);
    await tester.enterText(find.byType(TextField), 'Remo Pendlay');
    await elegirGrupo(tester, 'Espalda');
    await guardar(tester);
    expect(find.text('INICIO'), findsOneWidget);
    expect(
      repo.ejercicios.whereType<Propio>().map((e) => e.nombre),
      contains('Remo Pendlay'),
    );
  });

  testWidgets('si falla el guardado muestra el aviso y conserva el texto', (
    tester,
  ) async {
    await abrir(tester);
    await tester.enterText(find.byType(TextField), 'Remo Pendlay');
    await elegirGrupo(tester, 'Espalda');
    repo.fallarGuardar = true;
    await guardar(tester);
    expect(
      find.text('No se pudo guardar. Inténtalo de nuevo.'),
      findsOneWidget,
    );
    expect(find.text('Remo Pendlay'), findsOneWidget);
    expect(find.text('Nuevo ejercicio'), findsOneWidget);
  });

  testWidgets('editar muestra los datos; Cancelar en el diálogo no borra', (
    tester,
  ) async {
    await abrir(tester, id: 10);
    expect(find.text('Editar ejercicio'), findsOneWidget);
    expect(find.text('Remo T'), findsOneWidget);
    expect(find.text('Espalda'), findsOneWidget);

    await tester.tap(find.text('Borrar'));
    await tester.pumpAndSettle();
    expect(find.text('¿Borrar «Remo T»?'), findsOneWidget);
    expect(find.textContaining('Se usa en tu rutina'), findsNothing);

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('Editar ejercicio'), findsOneWidget);
    expect(repo.ejercicios.map((e) => e.id), contains(10));
  });

  testWidgets('confirmar el borrado elimina y cierra', (tester) async {
    await abrir(tester, id: 10);
    await tester.tap(find.text('Borrar'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Borrar'));
    await tester.pumpAndSettle();
    expect(find.text('INICIO'), findsOneWidget);
    expect(repo.ejercicios.map((e) => e.id), isNot(contains(10)));
  });

  testWidgets('si está en uso el diálogo lo avisa y se archiva', (
    tester,
  ) async {
    repo.enUso.add(10);
    await abrir(tester, id: 10);
    await tester.tap(find.text('Borrar'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Se usa en tu rutina'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Borrar'));
    await tester.pumpAndSettle();
    expect(find.text('INICIO'), findsOneWidget);
    expect(repo.ejercicios.firstWhere((e) => e.id == 10).estaArchivado, isTrue);
  });

  testWidgets('si falla el borrado muestra el aviso y sigue en el formulario', (
    tester,
  ) async {
    await abrir(tester, id: 10);
    repo.fallarBorrar = true;
    await tester.tap(find.text('Borrar'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Borrar'));
    await tester.pumpAndSettle();
    expect(find.text('No se pudo borrar. Inténtalo de nuevo.'), findsOneWidget);
    expect(find.text('Editar ejercicio'), findsOneWidget);
  });

  testWidgets('volver sin guardar no crea nada', (tester) async {
    await abrir(tester);
    await tester.enterText(find.byType(TextField), 'Sin guardar');
    await tester.binding.handlePopRoute(); // botón "atrás" del sistema
    await tester.pumpAndSettle();
    expect(find.text('INICIO'), findsOneWidget);
    expect(repo.ejercicios, hasLength(2));
  });
}
