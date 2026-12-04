import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';

void main() {
  test('hay 35 ejercicios predefinidos con claves únicas', () {
    expect(EjercicioPredefinido.values, hasLength(35));
    final claves = EjercicioPredefinido.values.map((e) => e.name).toSet();
    expect(claves, hasLength(35));
  });

  test('el reparto por grupo muscular es el del anexo de la spec', () {
    int cuenta(GrupoMuscular grupo) =>
        EjercicioPredefinido.values.where((e) => e.grupo == grupo).length;

    expect(cuenta(GrupoMuscular.pecho), 5);
    expect(cuenta(GrupoMuscular.espalda), 5);
    expect(cuenta(GrupoMuscular.hombros), 4);
    expect(cuenta(GrupoMuscular.biceps), 3);
    expect(cuenta(GrupoMuscular.triceps), 3);
    expect(cuenta(GrupoMuscular.piernas), 7);
    expect(cuenta(GrupoMuscular.gluteos), 4);
    expect(cuenta(GrupoMuscular.abdomen), 4);
  });

  test('los grupos musculares están en el orden de la spec', () {
    expect(GrupoMuscular.values, [
      GrupoMuscular.pecho,
      GrupoMuscular.espalda,
      GrupoMuscular.hombros,
      GrupoMuscular.biceps,
      GrupoMuscular.triceps,
      GrupoMuscular.piernas,
      GrupoMuscular.gluteos,
      GrupoMuscular.abdomen,
    ]);
  });
}
