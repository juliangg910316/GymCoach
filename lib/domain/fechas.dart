/// Utilidades de fechas locales sin hora (`yyyy-MM-dd`).
///
/// El día de un dato es siempre la fecha local, nunca UTC. Las cuentas de
/// días se hacen con fechas UTC construidas a partir de año, mes y día para
/// que no las altere el cambio de hora.
library;

/// La fecha local de [momento], sin hora.
DateTime soloFecha(DateTime momento) =>
    DateTime(momento.year, momento.month, momento.day);

/// Suma [dias] días de calendario a [fecha] (sin hora).
DateTime sumarDias(DateTime fecha, int dias) =>
    DateTime(fecha.year, fecha.month, fecha.day + dias);

/// El lunes de la semana de [fecha] (la semana empieza en lunes).
DateTime lunesDe(DateTime fecha) =>
    sumarDias(fecha, -(fecha.weekday - DateTime.monday));

/// Días de calendario de [desde] a [hasta] (negativo si [hasta] es antes).
int diasEntre(DateTime desde, DateTime hasta) => DateTime.utc(
  hasta.year,
  hasta.month,
  hasta.day,
).difference(DateTime.utc(desde.year, desde.month, desde.day)).inDays;

/// La fecha en formato `yyyy-MM-dd`.
String aTextoIso(DateTime fecha) {
  String dos(int n) => n.toString().padLeft(2, '0');
  return '${fecha.year.toString().padLeft(4, '0')}-${dos(fecha.month)}-'
      '${dos(fecha.day)}';
}

/// Lee una fecha `yyyy-MM-dd` como fecha local sin hora.
DateTime desdeTextoIso(String texto) {
  final partes = texto.split('-').map(int.parse).toList();
  return DateTime(partes[0], partes[1], partes[2]);
}
