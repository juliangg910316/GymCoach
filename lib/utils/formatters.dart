/// Formato de pesos, medidas y fechas para mostrarlos (RC-4).
///
/// - Pesos y medidas: reciben el valor guardado (kg o cm), la unidad
///   elegida y el idioma activo; 1 decimal como máximo, sin decimal si es
///   cero y sin separador de miles (spec 001, decisión D-8).
/// - Fechas: en el formato del idioma activo (spec 002, decisión D-6).
library;

import 'package:intl/intl.dart';

import '../domain/models/unidades.dart';
import '../domain/unidades.dart';

/// Peso guardado en [kg] mostrado en [unidad] (`45,4 kg`, `100 lb`).
String formatearPeso(double kg, UnidadPeso unidad, String locale) =>
    formatearPesoEnUnidad(desdeKg(kg, unidad), unidad, locale);

String _simboloPeso(UnidadPeso unidad) => switch (unidad) {
  UnidadPeso.kg => 'kg',
  UnidadPeso.lb => 'lb',
};

/// Peso ya expresado en [unidad] (no en kg) con su símbolo, p. ej. una
/// distancia al objetivo o un punto de la gráfica (spec 005).
String formatearPesoEnUnidad(double valor, UnidadPeso unidad, String locale) =>
    '${_numero(valor, locale)} ${_simboloPeso(unidad)}';

/// Medida guardada en [cm] mostrada en [unidad] (`92,6 cm`, `15 in`).
String formatearMedida(double cm, UnidadMedida unidad, String locale) =>
    formatearMedidaEnUnidad(desdeCm(cm, unidad), unidad, locale);

/// Medida ya expresada en [unidad] (no en cm) con su símbolo (spec 006).
String formatearMedidaEnUnidad(
  double valor,
  UnidadMedida unidad,
  String locale,
) => '${_numero(valor, locale)} ${simboloMedida(unidad)}';

/// Símbolo de la unidad de medida (`cm`, `in`).
String simboloMedida(UnidadMedida unidad) => switch (unidad) {
  UnidadMedida.cm => 'cm',
  UnidadMedida.inch => 'in',
};

/// Medida guardada en [cm] como número en [unidad], sin símbolo y con 1
/// decimal como máximo, para rellenar un campo editable (spec 006).
String formatearMedidaEditable(double cm, UnidadMedida unidad, String locale) =>
    _numero(desdeCm(cm, unidad), locale);

/// Peso guardado en [kg] como número en [unidad], sin símbolo y con hasta
/// 2 decimales, para rellenar un campo editable (`45,36`, `100`).
///
/// Con [decimales] = 1 sirve para los campos que solo admiten 1 decimal
/// (el peso corporal, spec 005).
String formatearPesoEditable(
  double kg,
  UnidadPeso unidad,
  String locale, {
  int decimales = 2,
}) {
  final formato = NumberFormat.decimalPattern(locale)
    ..minimumFractionDigits = 0
    ..maximumFractionDigits = decimales
    ..turnOffGrouping();
  return formato.format(redondear(desdeKg(kg, unidad), decimales));
}

/// Número con 1 decimal como máximo y sin separador de miles (`44,1`).
String formatearNumero(double valor, String locale) => _numero(valor, locale);

/// Símbolo de la unidad de peso (`kg`, `lb`).
String simboloPeso(UnidadPeso unidad) => _simboloPeso(unidad);

String _numero(double valor, String locale) {
  final formato = NumberFormat.decimalPattern(locale)
    ..minimumFractionDigits = 0
    ..maximumFractionDigits = 1
    ..turnOffGrouping();
  return formato.format(redondear(valor, 1));
}

/// Patrones de la fecha larga sin año, por idioma.
const _patronesFechaLarga = {
  'es': "EEEE d 'de' MMMM",
  'pt': "EEEE, d 'de' MMMM",
  'en': 'EEEE, MMMM d',
};

/// Fecha larga sin año: `lunes 8 de diciembre`,
/// `segunda-feira, 8 de dezembro`, `Monday, December 8`.
String formatearFechaLarga(DateTime fecha, String locale) {
  final idioma = locale.split(RegExp('[-_]')).first;
  final patron = _patronesFechaLarga[idioma] ?? _patronesFechaLarga['en']!;
  return DateFormat(patron, idioma).format(fecha);
}

/// Fecha corta sin año, para la línea de la última vez (spec 003, RF-24):
/// `12 ene`, `12 de jan.`, `Jan 12`.
String formatearFechaCorta(DateTime fecha, String locale) =>
    DateFormat.MMMd(locale).format(fecha);

/// Fecha completa con año, para campos de formulario.
String formatearFecha(DateTime fecha, String locale) =>
    DateFormat.yMMMMEEEEd(locale).format(fecha);

/// Mes y año del calendario de asistencia: `enero de 2026`,
/// `janeiro de 2026`, `January 2026`.
String formatearMes(DateTime mes, String locale) =>
    DateFormat.yMMMM(locale).format(mes);

/// Iniciales de los días de la semana, de lunes a domingo, en el idioma
/// activo (`L M X J V S D`, `S T Q Q S S D`, `M T W T F S S`).
List<String> inicialesDias(String locale) {
  final formato = DateFormat('EEEEE', locale);
  // 5 de enero de 2026 es lunes.
  return [for (var i = 0; i < 7; i++) formato.format(DateTime(2026, 1, 5 + i))];
}

/// Cambio de peso guardado en [kg] mostrado en [unidad] con su signo
/// (`−0,8 kg`, `+1,2 lb`, `0 kg`; spec 005, RF-2 y RF-9).
String formatearCambioPeso(double kg, UnidadPeso unidad, String locale) {
  final valor = redondear(desdeKg(kg, unidad), 1);
  final signo = valor > 0
      ? '+'
      : valor < 0
      ? '−'
      : '';
  return '$signo${formatearPesoEnUnidad(valor.abs(), unidad, locale)}';
}

/// Cambio de una medida guardada en [cm] mostrado en [unidad] con su signo
/// (`−0,7 cm`, `+1 in`, `0 cm`; spec 006, RF-5 y RF-9).
String formatearCambioMedida(double cm, UnidadMedida unidad, String locale) {
  final valor = redondear(desdeCm(cm, unidad), 1);
  final signo = valor > 0
      ? '+'
      : valor < 0
      ? '−'
      : '';
  return '$signo${formatearMedidaEnUnidad(valor.abs(), unidad, locale)}';
}
