import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/ciclo.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';

void main() {
  final inicio = DateTime(2025, 12, 29); // lunes

  group('semanaDelCiclo', () {
    test('en una rutina semanal siempre es 1', () {
      expect(
        semanaDelCiclo(
          inicio: inicio,
          tipo: TipoRutina.semanal,
          hoy: DateTime(2026, 1, 22),
        ),
        1,
      );
      expect(
        semanaDelCiclo(inicio: inicio, tipo: TipoRutina.semanal, hoy: inicio),
        1,
      );
    });

    test('ejemplo de la spec: 2025-12-29 → 2026-01-22 es la semana 4', () {
      expect(
        semanaDelCiclo(
          inicio: inicio,
          tipo: TipoRutina.mensual,
          hoy: DateTime(2026, 1, 22),
        ),
        4,
      );
    });

    test('el ciclo se repite: 5 semanas después es la semana 2', () {
      expect(
        semanaDelCiclo(
          inicio: inicio,
          tipo: TipoRutina.mensual,
          hoy: DateTime(2026, 2, 2),
        ),
        2,
      );
    });

    test('el domingo pertenece a la semana que empezó el lunes anterior', () {
      expect(
        semanaDelCiclo(
          inicio: inicio,
          tipo: TipoRutina.mensual,
          hoy: DateTime(2026, 1, 4),
        ),
        1,
      );
      expect(
        semanaDelCiclo(
          inicio: inicio,
          tipo: TipoRutina.mensual,
          hoy: DateTime(2026, 1, 5),
        ),
        2,
      );
    });

    test('antes del inicio no hay semana del ciclo', () {
      final hoy = DateTime(2025, 12, 28);
      expect(
        semanaDelCiclo(inicio: inicio, tipo: TipoRutina.mensual, hoy: hoy),
        isNull,
      );
      expect(haEmpezado(inicio: inicio, hoy: hoy), isFalse);
      expect(haEmpezado(inicio: inicio, hoy: inicio), isTrue);
    });
  });

  test('la fecha de inicio por defecto es el lunes de esta semana', () {
    expect(
      fechaInicioPorDefecto(DateTime(2026, 1, 22, 9)),
      DateTime(2026, 1, 19),
    );
    expect(fechaInicioPorDefecto(DateTime(2026, 1, 25)), DateTime(2026, 1, 19));
  });

  test('el último lunes permitido es el de la semana siguiente', () {
    expect(ultimoLunesPermitido(DateTime(2026, 1, 22)), DateTime(2026, 1, 26));
  });

  group('esFechaInicioValida (hoy jueves 2026-01-22)', () {
    final hoy = DateTime(2026, 1, 22);

    test('lunes pasados, el de esta semana y el siguiente son válidos', () {
      expect(esFechaInicioValida(DateTime(2024, 6, 3), hoy: hoy), isTrue);
      expect(esFechaInicioValida(DateTime(2026, 1, 19), hoy: hoy), isTrue);
      expect(esFechaInicioValida(DateTime(2026, 1, 26), hoy: hoy), isTrue);
    });

    test('un martes o el lunes de dentro de dos semanas no son válidos', () {
      expect(esFechaInicioValida(DateTime(2026, 1, 20), hoy: hoy), isFalse);
      expect(esFechaInicioValida(DateTime(2026, 2, 2), hoy: hoy), isFalse);
    });
  });

  test('semana inicial del selector: la de hoy o la 1 si no ha empezado', () {
    expect(
      semanaInicialDelSelector(
        inicio: inicio,
        tipo: TipoRutina.mensual,
        hoy: DateTime(2026, 1, 22),
      ),
      4,
    );
    expect(
      semanaInicialDelSelector(
        inicio: DateTime(2026, 1, 26),
        tipo: TipoRutina.mensual,
        hoy: DateTime(2026, 1, 22),
      ),
      1,
    );
  });

  test('número de semanas de cada tipo', () {
    expect(TipoRutina.semanal.semanas, 1);
    expect(TipoRutina.mensual.semanas, 4);
  });
}
