/// Conversión de unidades y lectura de números (RF-31 a RF-35).
///
/// Se guarda siempre en kg y cm con 2 decimales; se muestra en la unidad
/// elegida (el formato está en `utils/formatters.dart`).
library;

import 'models/unidades.dart';

/// Kilogramos por libra (valor exacto).
const kgPorLb = 0.45359237;

/// Centímetros por pulgada (valor exacto).
const cmPorIn = 2.54;

/// Redondea [valor] a [decimales] decimales.
double redondear(double valor, int decimales) {
  var factor = 1;
  for (var i = 0; i < decimales; i++) {
    factor *= 10;
  }
  return (valor * factor).round() / factor;
}

/// Convierte a kg un peso escrito en [unidad] (2 decimales, para guardar).
double aKg(double valor, UnidadPeso unidad) =>
    redondear(unidad == UnidadPeso.lb ? valor * kgPorLb : valor, 2);

/// Convierte a cm una medida escrita en [unidad] (2 decimales, para
/// guardar).
double aCm(double valor, UnidadMedida unidad) =>
    redondear(unidad == UnidadMedida.inch ? valor * cmPorIn : valor, 2);

/// Convierte un peso guardado en kg a [unidad], sin redondear.
double desdeKg(double kg, UnidadPeso unidad) =>
    unidad == UnidadPeso.lb ? kg / kgPorLb : kg;

/// Convierte una medida guardada en cm a [unidad], sin redondear.
double desdeCm(double cm, UnidadMedida unidad) =>
    unidad == UnidadMedida.inch ? cm / cmPorIn : cm;

final _numeroValido = RegExp(r'^\d+([.,]\d{1,2})?$');

/// Lee un número escrito por el usuario: acepta coma o punto decimal y
/// espacios en los extremos. Devuelve `null` si no es un número no
/// negativo con como máximo 2 decimales.
double? leerNumero(String texto) {
  final limpio = texto.trim();
  if (!_numeroValido.hasMatch(limpio)) return null;
  return double.parse(limpio.replaceAll(',', '.'));
}
