/// Periodo de las gráficas de evolución (peso y medidas, specs 005 y 006).
library;

import 'fechas.dart';

/// 30 días, 90 días o todo.
enum PeriodoGrafica { dias30, dias90, todo }

/// Los elementos de [items] cuyo día ([diaDe]) cae en [periodo]: los 30 o
/// 90 días que terminan [hoy], ambos incluidos, o todos.
List<T> enPeriodo<T>(
  List<T> items,
  DateTime Function(T) diaDe,
  PeriodoGrafica periodo, {
  required DateTime hoy,
}) {
  final dias = switch (periodo) {
    PeriodoGrafica.dias30 => 30,
    PeriodoGrafica.dias90 => 90,
    PeriodoGrafica.todo => null,
  };
  if (dias == null) return items;
  final desde = sumarDias(hoy, -(dias - 1));
  return [
    for (final item in items)
      if (diasEntre(desde, diaDe(item)) >= 0) item,
  ];
}
