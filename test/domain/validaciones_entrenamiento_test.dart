import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/validaciones_entrenamiento.dart';

void main() {
  ValidacionSerie validar(
    String peso,
    String reps, {
    UnidadPeso unidad = UnidadPeso.kg,
  }) => validarSerie(peso: peso, reps: reps, unidad: unidad);

  test('repeticiones: enteros de 1 a 100', () {
    expect(validar('60', '1'), const SerieValida(pesoKg: 60, reps: 1));
    expect(validar('60', '100'), const SerieValida(pesoKg: 60, reps: 100));
    for (final reps in ['0', '101', 'a', '8,5', '']) {
      expect(
        validar('60', reps),
        const SerieConErrores(errorReps: true),
        reason: reps,
      );
    }
  });

  test('peso vacío se guarda como 0 (peso corporal)', () {
    expect(validar('', '12'), const SerieValida(pesoKg: 0, reps: 12));
    expect(validar('  ', '12'), const SerieValida(pesoKg: 0, reps: 12));
    expect(validar('0', '12'), const SerieValida(pesoKg: 0, reps: 12));
  });

  test('peso en la unidad elegida, guardado en kg', () {
    expect(
      validar('100', '8', unidad: UnidadPeso.lb),
      const SerieValida(pesoKg: 45.36, reps: 8),
    );
    expect(validar('22,5', '8'), const SerieValida(pesoKg: 22.5, reps: 8));
    expect(validar('1000', '1'), const SerieValida(pesoKg: 1000, reps: 1));
  });

  test('peso no válido', () {
    for (final peso in ['1000,01', '-5', 'abc', '1.000']) {
      expect(
        validar(peso, '8'),
        const SerieConErrores(errorPeso: true),
        reason: peso,
      );
    }
  });

  test('dos errores a la vez', () {
    expect(
      validar('abc', '0'),
      const SerieConErrores(errorPeso: true, errorReps: true),
    );
  });
}
