/// Tipo de rutina: semanal (1 semana) o mensual (ciclo de 4 semanas).
library;

/// Tipo de rutina y su número de semanas.
enum TipoRutina {
  semanal(1),
  mensual(4);

  const TipoRutina(this.semanas);

  /// Semanas del ciclo.
  final int semanas;
}
