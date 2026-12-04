import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/unidades.dart';

void main() {
  test('factores de conversión exactos', () {
    expect(kgPorLb, 0.45359237);
    expect(cmPorIn, 2.54);
  });

  group('a kg y cm (lo que se guarda, 2 decimales)', () {
    test('ejemplos de la spec', () {
      expect(aKg(100, UnidadPeso.lb), 45.36);
      expect(aCm(15, UnidadMedida.inch), 38.10);
      expect(aKg(80, UnidadPeso.kg), 80.00);
      expect(aCm(92.5, UnidadMedida.cm), 92.5);
    });

    test('cero', () {
      expect(aKg(0, UnidadPeso.lb), 0);
      expect(aCm(0, UnidadMedida.inch), 0);
    });
  });

  test('desde kg y cm a la unidad elegida', () {
    expect(redondear(desdeKg(45.36, UnidadPeso.lb), 1), 100);
    expect(desdeKg(45.36, UnidadPeso.kg), 45.36);
    expect(redondear(desdeCm(38.10, UnidadMedida.inch), 1), 15);
    expect(desdeCm(38.10, UnidadMedida.cm), 38.10);
  });

  group('leerNumero', () {
    test('acepta coma, punto y espacios en los extremos', () {
      expect(leerNumero('22,5'), 22.5);
      expect(leerNumero('22.5'), 22.5);
      expect(leerNumero(' 22,55 '), 22.55);
      expect(leerNumero('0'), 0);
      expect(leerNumero('100'), 100);
    });

    test(
      'rechaza lo que no es un número no negativo con hasta 2 decimales',
      () {
        for (final texto in [
          '',
          ' ',
          '-5',
          '22,555',
          '20kg',
          '1.000,5',
          ',5',
          '5,',
          'abc',
        ]) {
          expect(leerNumero(texto), isNull, reason: texto);
        }
      },
    );
  });

  test('ida y vuelta sin cambiar el número mostrado (0 a 1000, paso 0,1)', () {
    for (var decimas = 0; decimas <= 10000; decimas++) {
      final valor = decimas / 10;
      final lb = redondear(
        desdeKg(aKg(valor, UnidadPeso.lb), UnidadPeso.lb),
        1,
      );
      final pulgadas = redondear(
        desdeCm(aCm(valor, UnidadMedida.inch), UnidadMedida.inch),
        1,
      );
      expect(lb, valor, reason: '$valor lb');
      expect(pulgadas, valor, reason: '$valor in');
    }
  });

  test('las preferencias por defecto son kg y cm', () {
    const preferencias = Preferencias();
    expect(preferencias.unidadPeso, UnidadPeso.kg);
    expect(preferencias.unidadMedida, UnidadMedida.cm);
  });
}
