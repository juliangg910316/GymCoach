/// Reglas de la asistencia (spec 004): estado de cada día, adherencia de un
/// periodo, resumen del mes, últimas 4 semanas, racha y cuadrícula del mes.
///
/// Lo previsto se calcula con la rutina actual (no se guarda). Todas las
/// funciones reciben "hoy" como parámetro; las fechas son locales sin hora.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'entrenamiento_del_dia.dart';
import 'fechas.dart';
import 'models/rutina.dart';

part 'asistencia.freezed.dart';

/// Estado de un día en el calendario de asistencia (RF-4).
enum EstadoDia {
  /// Previsto y entrenado.
  entrenado,

  /// Entrenado sin estar previsto.
  extra,

  /// Previsto, anterior a hoy y sin entrenar.
  falta,

  /// Hoy, previsto y aún sin entrenar.
  pendiente,

  /// Previsto en el futuro.
  previsto,

  /// Sin nada previsto ni entrenado.
  ninguno,
}

/// Días previstos contables de un periodo y cuántos se entrenaron (RF-7).
@freezed
abstract class Adherencia with _$Adherencia {
  const factory Adherencia({required int previstos, required int entrenados}) =
      _Adherencia;

  const Adherencia._();

  /// Porcentaje entero redondeado, o `null` si no hay días previstos (RF-9).
  int? get porcentaje =>
      previstos == 0 ? null : (entrenados * 100 / previstos).round();
}

/// Adherencia, faltas y días extra de un mes, hasta hoy (RF-7).
@freezed
abstract class ResumenMes with _$ResumenMes {
  const factory ResumenMes({
    required Adherencia adherencia,
    required int faltas,
    required int extras,
  }) = _ResumenMes;
}

/// El estado de [dia] según la [rutina] actual y los días [entrenados]
/// (días con alguna serie hecha), con [hoy] como referencia (RF-4, RF-10).
EstadoDia estadoDia(
  DateTime dia, {
  required Rutina? rutina,
  required Set<DateTime> entrenados,
  required DateTime hoy,
}) {
  final previsto = previstoPara(rutina, dia) != null;
  if (diasEntre(hoy, dia) > 0) {
    return previsto ? EstadoDia.previsto : EstadoDia.ninguno;
  }
  if (entrenados.contains(soloFecha(dia))) {
    return previsto ? EstadoDia.entrenado : EstadoDia.extra;
  }
  if (previsto) {
    return diasEntre(dia, hoy) == 0 ? EstadoDia.pendiente : EstadoDia.falta;
  }
  return EstadoDia.ninguno;
}

/// Los estados de los días de [desde] a [hasta], sin pasar de [hoy].
Iterable<EstadoDia> _estadosHastaHoy({
  required DateTime desde,
  required DateTime hasta,
  required Rutina? rutina,
  required Set<DateTime> entrenados,
  required DateTime hoy,
}) sync* {
  final fin = diasEntre(hasta, hoy) < 0 ? hoy : hasta;
  for (
    var dia = soloFecha(desde);
    diasEntre(dia, fin) >= 0;
    dia = sumarDias(dia, 1)
  ) {
    yield estadoDia(dia, rutina: rutina, entrenados: entrenados, hoy: hoy);
  }
}

Adherencia _adherenciaDe(Iterable<EstadoDia> estados) {
  var previstos = 0;
  var entrenados = 0;
  for (final estado in estados) {
    switch (estado) {
      case EstadoDia.entrenado:
        previstos++;
        entrenados++;
      case EstadoDia.falta:
        previstos++;
      case EstadoDia.extra ||
          EstadoDia.pendiente ||
          EstadoDia.previsto ||
          EstadoDia.ninguno:
        break;
    }
  }
  return Adherencia(previstos: previstos, entrenados: entrenados);
}

/// Adherencia de [desde] a [hasta] (incluidos), contando solo hasta [hoy] y
/// sin contar hoy si está pendiente (RF-7, RF-8).
Adherencia adherencia({
  required DateTime desde,
  required DateTime hasta,
  required Rutina? rutina,
  required Set<DateTime> entrenados,
  required DateTime hoy,
}) => _adherenciaDe(
  _estadosHastaHoy(
    desde: desde,
    hasta: hasta,
    rutina: rutina,
    entrenados: entrenados,
    hoy: hoy,
  ),
);

/// Resumen del mes de [mes] hasta [hoy]: adherencia, faltas y extras (RF-7).
ResumenMes resumenMes(
  DateTime mes, {
  required Rutina? rutina,
  required Set<DateTime> entrenados,
  required DateTime hoy,
}) {
  final estados = _estadosHastaHoy(
    desde: primeroDeMes(mes),
    hasta: ultimoDeMes(mes),
    rutina: rutina,
    entrenados: entrenados,
    hoy: hoy,
  ).toList();
  return ResumenMes(
    adherencia: _adherenciaDe(estados),
    faltas: estados.where((e) => e == EstadoDia.falta).length,
    extras: estados.where((e) => e == EstadoDia.extra).length,
  );
}

/// Adherencia de los 28 días que terminan hoy, hoy incluido (RF-8).
Adherencia ultimas4Semanas({
  required Rutina? rutina,
  required Set<DateTime> entrenados,
  required DateTime hoy,
}) => adherencia(
  desde: sumarDias(hoy, -27),
  hasta: hoy,
  rutina: rutina,
  entrenados: entrenados,
  hoy: hoy,
);

/// El día 1 del mes de [fecha].
DateTime primeroDeMes(DateTime fecha) => DateTime(fecha.year, fecha.month);

/// El último día del mes de [fecha].
DateTime ultimoDeMes(DateTime fecha) =>
    DateTime(fecha.year, fecha.month + 1, 0);

/// El día 1 del mes que está [meses] meses después de [fecha] (o antes si es
/// negativo).
DateTime sumarMeses(DateTime fecha, int meses) =>
    DateTime(fecha.year, fecha.month + meses);

/// `true` si el mes de [mes] es anterior al de [hoy] (RF-6).
bool puedeAvanzarMes(DateTime mes, {required DateTime hoy}) =>
    mes.year * 12 + mes.month < hoy.year * 12 + hoy.month;

/// Las semanas (de lunes a domingo) del mes de [mes], con `null` en los
/// días que pertenecen a otro mes (RF-3).
List<List<DateTime?>> semanasDelMes(DateTime mes) {
  final primero = primeroDeMes(mes);
  final ultimo = ultimoDeMes(mes);
  return [
    for (
      var lunes = lunesDe(primero);
      diasEntre(lunes, ultimo) >= 0;
      lunes = sumarDias(lunes, 7)
    )
      [
        for (var i = 0; i < 7; i++)
          if (sumarDias(lunes, i) case final dia
              when dia.month == primero.month && dia.year == primero.year)
            dia
          else
            null,
      ],
  ];
}

/// Semanas cumplidas seguidas hasta [hoy] (RF-12; plan §4.3, D-4).
///
/// La semana en curso suma cuando ya está cumplida y la rompe una falta.
/// Las semanas sin días previstos ni suman ni rompen, y no se cuenta antes
/// del inicio de la rutina.
int racha({
  required Rutina? rutina,
  required Set<DateTime> entrenados,
  required DateTime hoy,
}) {
  if (rutina == null) return 0;
  List<EstadoDia> semana(DateTime lunes) => [
    for (var i = 0; i < 7; i++)
      estadoDia(
        sumarDias(lunes, i),
        rutina: rutina,
        entrenados: entrenados,
        hoy: hoy,
      ),
  ];
  bool conPrevistos(List<EstadoDia> e) =>
      e.any((d) => d != EstadoDia.extra && d != EstadoDia.ninguno);

  final actual = semana(lunesDe(hoy));
  if (actual.contains(EstadoDia.falta)) return 0;
  var n =
      conPrevistos(actual) &&
          !actual.contains(EstadoDia.pendiente) &&
          !actual.contains(EstadoDia.previsto)
      ? 1
      : 0;
  for (
    var lunes = sumarDias(lunesDe(hoy), -7);
    diasEntre(lunesDe(rutina.fechaInicio), lunes) >= 0;
    lunes = sumarDias(lunes, -7)
  ) {
    final estados = semana(lunes);
    if (!conPrevistos(estados)) continue;
    if (estados.contains(EstadoDia.falta)) break;
    n++;
  }
  return n;
}
