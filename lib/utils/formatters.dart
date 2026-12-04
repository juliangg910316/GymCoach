/// Formato de pesos y medidas para mostrarlos (RF-33, RC-4).
///
/// Recibe el valor guardado (kg o cm), la unidad elegida y el idioma
/// activo; muestra 1 decimal como máximo, sin decimal si es cero y sin
/// separador de miles (decisión D-8 del plan).
library;

import 'package:intl/intl.dart';

import '../domain/models/unidades.dart';
import '../domain/unidades.dart';

/// Peso guardado en [kg] mostrado en [unidad] (`45,4 kg`, `100 lb`).
String formatearPeso(double kg, UnidadPeso unidad, String locale) {
  final simbolo = switch (unidad) {
    UnidadPeso.kg => 'kg',
    UnidadPeso.lb => 'lb',
  };
  return '${_numero(desdeKg(kg, unidad), locale)} $simbolo';
}

/// Medida guardada en [cm] mostrada en [unidad] (`92,6 cm`, `15 in`).
String formatearMedida(double cm, UnidadMedida unidad, String locale) {
  final simbolo = switch (unidad) {
    UnidadMedida.cm => 'cm',
    UnidadMedida.inch => 'in',
  };
  return '${_numero(desdeCm(cm, unidad), locale)} $simbolo';
}

String _numero(double valor, String locale) {
  final formato = NumberFormat.decimalPattern(locale)
    ..minimumFractionDigits = 0
    ..maximumFractionDigits = 1
    ..turnOffGrouping();
  return formato.format(redondear(valor, 1));
}
