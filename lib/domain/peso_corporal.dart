/// Reglas del peso corporal (spec 005): validación del peso escrito, peso
/// actual, cambios a 7 y 30 días, distancia al objetivo, periodos de la
/// gráfica y diferencias de la lista.
///
/// Los registros llegan ordenados por fecha ascendente. Las funciones que
/// dependen del día reciben "hoy" como parámetro.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'fechas.dart';
import 'models/registro_peso.dart';
import 'models/unidades.dart';
import 'unidades.dart';

part 'peso_corporal.freezed.dart';

/// Peso mínimo válido, en kg (spec 005, definiciones).
const pesoMinimoKg = 20.0;

/// Peso máximo válido, en kg.
const pesoMaximoKg = 300.0;

/// Resultado de validar un peso escrito (RF-12, RF-17).
@freezed
sealed class ValidacionPeso with _$ValidacionPeso {
  /// Peso válido, ya convertido a kg con 2 decimales.
  const factory ValidacionPeso.valido({required double pesoKg}) = PesoValido;

  /// Peso no válido; [min] y [max] son los límites en la unidad escrita.
  const factory ValidacionPeso.noValido({
    required double min,
    required double max,
  }) = PesoNoValido;
}

/// Límites del peso en [unidad], redondeados a 1 decimal (plan §10, D-4):
/// 20–300 kg, 44,1–661,4 lb.
({double min, double max}) limitesPeso(UnidadPeso unidad) => (
  min: redondear(desdeKg(pesoMinimoKg, unidad), 1),
  max: redondear(desdeKg(pesoMaximoKg, unidad), 1),
);

/// Número con como máximo 1 decimal, con coma o punto (D-5).
final _pesoEscrito = RegExp(r'^\d+([.,]\d)?$');

/// Valida un peso escrito en [unidad] y lo convierte a kg (RF-12, RF-19).
ValidacionPeso validarPeso(String texto, UnidadPeso unidad) {
  final (:min, :max) = limitesPeso(unidad);
  final limpio = texto.trim();
  final valor = _pesoEscrito.hasMatch(limpio)
      ? double.parse(limpio.replaceAll(',', '.'))
      : null;
  if (valor == null || valor < min || valor > max) {
    return ValidacionPeso.noValido(min: min, max: max);
  }
  return ValidacionPeso.valido(pesoKg: aKg(valor, unidad));
}

/// El registro más reciente, o `null` si no hay ninguno (RF-2).
RegistroPeso? pesoActual(List<RegistroPeso> registros) =>
    registros.isEmpty ? null : registros.last;

/// Peso actual menos el del registro más reciente que esté al menos [dias]
/// días antes que él, en kg; `null` si no hay ninguno (RF-2, D-8).
double? cambioEnDias(List<RegistroPeso> registros, int dias) {
  final actual = pesoActual(registros);
  if (actual == null) return null;
  final limite = sumarDias(actual.dia, -dias);
  final anterior = registros
      .where((r) => diasEntre(r.dia, limite) >= 0)
      .lastOrNull;
  return anterior == null ? null : actual.pesoKg - anterior.pesoKg;
}

/// Distancia entre el peso actual y el objetivo en [unidad], redondeada a
/// 1 decimal; si es 0, el objetivo está alcanzado (RF-3).
({double distancia, bool alcanzado}) distanciaAlObjetivo(
  double actualKg,
  double objetivoKg,
  UnidadPeso unidad,
) {
  final distancia = redondear(
    (desdeKg(actualKg, unidad) - desdeKg(objetivoKg, unidad)).abs(),
    1,
  );
  return (distancia: distancia, alcanzado: distancia == 0);
}

/// Periodo de la gráfica (RF-5).
enum PeriodoPeso { dias30, dias90, todo }

/// Los registros de [periodo]: los 30 o 90 días que terminan [hoy], o todos.
List<RegistroPeso> registrosDelPeriodo(
  List<RegistroPeso> registros,
  PeriodoPeso periodo, {
  required DateTime hoy,
}) {
  final dias = switch (periodo) {
    PeriodoPeso.dias30 => 30,
    PeriodoPeso.dias90 => 90,
    PeriodoPeso.todo => null,
  };
  if (dias == null) return registros;
  final desde = sumarDias(hoy, -(dias - 1));
  return [
    for (final r in registros)
      if (diasEntre(desde, r.dia) >= 0) r,
  ];
}

/// Los registros del más reciente al más antiguo, cada uno con su
/// diferencia en kg con el anterior en el tiempo (`null` en el primero,
/// RF-9).
List<({RegistroPeso registro, double? diferenciaKg})> conDiferencias(
  List<RegistroPeso> registros,
) => [
  for (var i = registros.length - 1; i >= 0; i--)
    (
      registro: registros[i],
      diferenciaKg: i == 0
          ? null
          : registros[i].pesoKg - registros[i - 1].pesoKg,
    ),
];

/// `true` si hay un registro en [dia] que no sea el de [excepto] (el que se
/// está editando), para pedir confirmación al sustituir (RF-14).
bool hayRegistroEn(
  List<RegistroPeso> registros,
  DateTime dia, {
  DateTime? excepto,
}) =>
    (excepto == null || diasEntre(excepto, dia) != 0) &&
    registros.any((r) => diasEntre(r.dia, dia) == 0);
