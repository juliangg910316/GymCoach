/// Reglas de las medidas corporales (spec 006): validación de una medida y
/// de una sesión, resumen por zona, historial y zonas ya medidas un día.
///
/// Las medidas llegan ordenadas por fecha ascendente.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'fechas.dart';
import 'models/medida.dart';
import 'models/unidades.dart';
import 'models/zona_medida.dart';
import 'unidades.dart';

part 'medidas_corporales.freezed.dart';

/// Medida mínima válida, en cm (spec 006, definiciones).
const medidaMinimaCm = 5.0;

/// Medida máxima válida, en cm.
const medidaMaximaCm = 300.0;

/// Resultado de validar una medida escrita (RF-11).
@freezed
sealed class ValidacionMedida with _$ValidacionMedida {
  /// Medida válida, ya convertida a cm con 2 decimales.
  const factory ValidacionMedida.valida({required double valorCm}) =
      MedidaValida;

  /// Medida no válida; [min] y [max] son los límites en la unidad escrita.
  const factory ValidacionMedida.noValida({
    required double min,
    required double max,
  }) = MedidaNoValida;
}

/// Resultado de validar una sesión de medidas (RF-11 a RF-13).
@freezed
sealed class ValidacionSesion with _$ValidacionSesion {
  /// Ningún campo escrito (RF-12).
  const factory ValidacionSesion.vacia() = SesionVacia;

  /// Algún campo escrito no es válido; no se guarda nada (D-8).
  const factory ValidacionSesion.conErrores({
    required Map<ZonaMedida, MedidaNoValida> errores,
  }) = SesionConErrores;

  /// Las medidas escritas, en cm; los campos vacíos no aparecen.
  const factory ValidacionSesion.valida({
    required Map<ZonaMedida, double> valoresCm,
  }) = SesionValida;
}

/// Última medida de una zona y sus cambios (RF-5).
@freezed
abstract class ResumenZona with _$ResumenZona {
  const factory ResumenZona({
    required ZonaMedida zona,
    required Medida ultima,

    /// Última menos la anterior, en cm; `null` con una sola medida.
    double? cambioAnteriorCm,

    /// Última menos la primera, en cm; `null` si la primera es también la
    /// anterior o no hay más de una.
    double? cambioPrimeraCm,

    /// Día de la primera medida, cuando hay [cambioPrimeraCm].
    DateTime? diaPrimera,
  }) = _ResumenZona;
}

/// Límites de una medida en [unidad], redondeados a 1 decimal (D-9):
/// 5–300 cm, 2–118,1 in.
({double min, double max}) limitesMedida(UnidadMedida unidad) => (
  min: redondear(desdeCm(medidaMinimaCm, unidad), 1),
  max: redondear(desdeCm(medidaMaximaCm, unidad), 1),
);

/// Número con como máximo 1 decimal, con coma o punto.
final _medidaEscrita = RegExp(r'^\d+([.,]\d)?$');

/// Valida una medida escrita en [unidad] y la convierte a cm (RF-11,
/// RF-18).
ValidacionMedida validarMedida(String texto, UnidadMedida unidad) {
  final (:min, :max) = limitesMedida(unidad);
  final limpio = texto.trim();
  final valor = _medidaEscrita.hasMatch(limpio)
      ? double.parse(limpio.replaceAll(',', '.'))
      : null;
  if (valor == null || valor < min || valor > max) {
    return ValidacionMedida.noValida(min: min, max: max);
  }
  return ValidacionMedida.valida(valorCm: aCm(valor, unidad));
}

/// Valida los campos de una sesión: ignora los vacíos y exige al menos uno
/// escrito y todos los escritos válidos (RF-11 a RF-13).
ValidacionSesion validarSesion(
  Map<ZonaMedida, String> textos,
  UnidadMedida unidad,
) {
  final valores = <ZonaMedida, double>{};
  final errores = <ZonaMedida, MedidaNoValida>{};
  for (final MapEntry(key: zona, value: texto) in textos.entries) {
    if (texto.trim().isEmpty) continue;
    switch (validarMedida(texto, unidad)) {
      case MedidaValida(:final valorCm):
        valores[zona] = valorCm;
      case final MedidaNoValida error:
        errores[zona] = error;
    }
  }
  if (errores.isNotEmpty) return ValidacionSesion.conErrores(errores: errores);
  if (valores.isEmpty) return const ValidacionSesion.vacia();
  return ValidacionSesion.valida(valoresCm: valores);
}

/// Una entrada por zona con medidas, en el orden fijo de las zonas (RF-5).
List<ResumenZona> resumenPorZona(List<Medida> medidas) => [
  for (final zona in ZonaMedida.values)
    if (_deZona(medidas, zona) case [..., final ultima] && final m)
      ResumenZona(
        zona: zona,
        ultima: ultima,
        cambioAnteriorCm: m.length >= 2
            ? ultima.valorCm - m[m.length - 2].valorCm
            : null,
        cambioPrimeraCm: m.length >= 3
            ? ultima.valorCm - m.first.valorCm
            : null,
        diaPrimera: m.length >= 3 ? m.first.dia : null,
      ),
];

List<Medida> _deZona(List<Medida> medidas, ZonaMedida zona) => [
  for (final m in medidas)
    if (m.zona == zona) m,
];

/// Las medidas de una zona de la más reciente a la más antigua, cada una
/// con su diferencia en cm con la anterior (`null` en la primera, RF-9).
List<({Medida medida, double? diferenciaCm})> historialDeZona(
  List<Medida> medidasZona,
) => [
  for (var i = medidasZona.length - 1; i >= 0; i--)
    (
      medida: medidasZona[i],
      diferenciaCm: i == 0
          ? null
          : medidasZona[i].valorCm - medidasZona[i - 1].valorCm,
    ),
];

/// Las zonas de [zonas] que ya tienen una medida en [dia], en el orden
/// fijo de las zonas. Si se edita una medida, [excepto] es su día
/// original: guardarla en ese mismo día no pide sustituir (RF-14, RF-15).
List<ZonaMedida> zonasOcupadas(
  List<Medida> medidas,
  DateTime dia,
  Iterable<ZonaMedida> zonas, {
  DateTime? excepto,
}) {
  if (excepto != null && diasEntre(excepto, dia) == 0) return const [];
  return [
    for (final zona in ZonaMedida.values)
      if (zonas.contains(zona) &&
          medidas.any((m) => m.zona == zona && diasEntre(m.dia, dia) == 0))
        zona,
  ];
}
