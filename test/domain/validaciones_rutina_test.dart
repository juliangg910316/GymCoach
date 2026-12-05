import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/validaciones_ejercicio.dart';
import 'package:gym_coach/domain/validaciones_rutina.dart';

void main() {
  group('validarNombreRutina', () {
    test('vacío, 40 y 41 caracteres', () {
      expect(validarNombreRutina(''), ErrorNombre.vacio);
      expect(validarNombreRutina('   '), ErrorNombre.vacio);
      expect(validarNombreRutina('a' * 40), isNull);
      expect(validarNombreRutina('  ${'a' * 40}  '), isNull);
      expect(validarNombreRutina('a' * 41), ErrorNombre.demasiadoLargo);
    });
  });

  group('nombre del día (opcional)', () {
    test('vacío o solo espacios queda sin nombre', () {
      expect(validarNombreDia(''), isNull);
      expect(limpiarNombreDia(''), isNull);
      expect(limpiarNombreDia('   '), isNull);
    });

    test('se guarda sin espacios en los extremos; más de 40 es error', () {
      expect(limpiarNombreDia('  Pecho y tríceps '), 'Pecho y tríceps');
      expect(validarNombreDia('a' * 40), isNull);
      expect(validarNombreDia('a' * 41), ErrorNombre.demasiadoLargo);
    });
  });

  test('leerEntero acepta solo enteros dentro del rango', () {
    expect(leerEntero('1', min: 1, max: 10), 1);
    expect(leerEntero(' 10 ', min: 1, max: 10), 10);
    for (final texto in ['0', '11', 'a', '2,5', '2.5', '', '-1']) {
      expect(leerEntero(texto, min: 1, max: 10), isNull, reason: texto);
    }
  });

  group('validarEjercicioPlanificado', () {
    ValidacionPlanificado validar(
      String series,
      String reps,
      String peso, [
      UnidadPeso unidad = UnidadPeso.kg,
    ]) => validarEjercicioPlanificado(
      series: series,
      reps: reps,
      peso: peso,
      unidad: unidad,
    );

    test('valores válidos, con y sin peso', () {
      expect(
        validar('3', '10', ''),
        const ValidacionPlanificado.valido(series: 3, reps: 10),
      );
      expect(
        validar('1', '1', '0'),
        const ValidacionPlanificado.valido(series: 1, reps: 1, pesoKg: 0),
      );
      expect(
        validar('10', '100', '22,5'),
        const ValidacionPlanificado.valido(series: 10, reps: 100, pesoKg: 22.5),
      );
      expect(
        validar('4', '8', '1000'),
        const ValidacionPlanificado.valido(series: 4, reps: 8, pesoKg: 1000),
      );
    });

    test('el peso se guarda en kg: 100 lb → 45,36 kg', () {
      expect(
        validar('4', '8', '100', UnidadPeso.lb),
        const ValidacionPlanificado.valido(series: 4, reps: 8, pesoKg: 45.36),
      );
    });

    test('series fuera de 1–10', () {
      for (final s in ['0', '11', 'a', '2,5']) {
        expect(
          validar(s, '10', ''),
          const ValidacionPlanificado.conErrores(errorSeries: true),
          reason: s,
        );
      }
    });

    test('repeticiones fuera de 1–100', () {
      for (final r in ['0', '101']) {
        expect(
          validar('3', r, ''),
          const ValidacionPlanificado.conErrores(errorReps: true),
          reason: r,
        );
      }
    });

    test('peso no válido o mayor que 1000', () {
      for (final p in ['1000,01', '-5', 'abc']) {
        expect(
          validar('3', '10', p),
          const ValidacionPlanificado.conErrores(errorPeso: true),
          reason: p,
        );
      }
    });

    test('varios errores a la vez', () {
      expect(
        validar('0', '101', 'abc'),
        const ValidacionPlanificado.conErrores(
          errorSeries: true,
          errorReps: true,
          errorPeso: true,
        ),
      );
    });
  });

  test('límites de la spec', () {
    expect(maxEjerciciosPorDia, 20);
    expect(pesoObjetivoMaximo, 1000);
  });
}
