import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/periodo_grafica.dart';

void main() {
  final hoy = DateTime(2026, 1, 22);
  final dias = [
    DateTime(2025, 10, 24),
    DateTime(2025, 10, 25),
    DateTime(2025, 12, 23),
    DateTime(2025, 12, 24),
    DateTime(2026, 1, 22),
  ];

  List<DateTime> de(PeriodoGrafica periodo) =>
      enPeriodo(dias, (d) => d, periodo, hoy: hoy);

  test('30 días: del 24 dic al 22 ene, ambos incluidos', () {
    expect(de(.dias30), [DateTime(2025, 12, 24), DateTime(2026, 1, 22)]);
  });

  test('90 días: desde el 25 oct', () {
    expect(de(.dias90), dias.sublist(1));
  });

  test('todo', () {
    expect(de(.todo), dias);
  });
}
