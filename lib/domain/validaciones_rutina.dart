/// Validaciones de la rutina, sus días y sus ejercicios planificados
/// (RF-9, RF-13 y RF-17 a RF-19 de la spec 002).
library;

import 'package:characters/characters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'models/unidades.dart';
import 'unidades.dart';
import 'validaciones_ejercicio.dart';

part 'validaciones_rutina.freezed.dart';

/// Máximo de ejercicios en un día.
const maxEjerciciosPorDia = 20;

/// Peso objetivo máximo, en la unidad elegida.
const pesoObjetivoMaximo = 1000;

/// Valida el nombre de la rutina (obligatorio, máximo 40 caracteres).
ErrorNombre? validarNombreRutina(String nombre) {
  final limpio = nombre.trim();
  if (limpio.isEmpty) return ErrorNombre.vacio;
  return _demasiadoLargo(limpio) ? ErrorNombre.demasiadoLargo : null;
}

/// Valida el nombre opcional de un día (máximo 40 caracteres).
ErrorNombre? validarNombreDia(String nombre) =>
    _demasiadoLargo(nombre.trim()) ? ErrorNombre.demasiadoLargo : null;

/// Nombre del día tal como se guarda: sin espacios en los extremos, o
/// `null` si queda vacío.
String? limpiarNombreDia(String nombre) {
  final limpio = nombre.trim();
  return limpio.isEmpty ? null : limpio;
}

bool _demasiadoLargo(String limpio) =>
    limpio.characters.length > longitudMaximaNombre;

final _entero = RegExp(r'^\d+$');

/// Lee un entero entre [min] y [max]; `null` si no lo es.
int? leerEntero(String texto, {required int min, required int max}) {
  final limpio = texto.trim();
  if (!_entero.hasMatch(limpio)) return null;
  final n = int.parse(limpio);
  return n < min || n > max ? null : n;
}

/// Resultado de validar los datos de un ejercicio planificado.
@freezed
sealed class ValidacionPlanificado with _$ValidacionPlanificado {
  /// Datos válidos; el peso ya está en kg.
  const factory ValidacionPlanificado.valido({
    required int series,
    required int reps,
    double? pesoKg,
  }) = Valido;

  /// Hay al menos un error.
  const factory ValidacionPlanificado.conErrores({
    @Default(false) bool errorSeries,
    @Default(false) bool errorReps,
    @Default(false) bool errorPeso,
  }) = ConErrores;
}

/// Valida series (1–10), repeticiones (1–100) y peso opcional (0–1000 en
/// [unidad]) tal como los escribe el usuario.
ValidacionPlanificado validarEjercicioPlanificado({
  required String series,
  required String reps,
  required String peso,
  required UnidadPeso unidad,
}) {
  final s = leerEntero(series, min: 1, max: 10);
  final r = leerEntero(reps, min: 1, max: 100);
  double? pesoKg;
  var errorPeso = false;
  if (peso.trim().isNotEmpty) {
    final valor = leerNumero(peso);
    if (valor == null || valor > pesoObjetivoMaximo) {
      errorPeso = true;
    } else {
      pesoKg = aKg(valor, unidad);
    }
  }
  if (s == null || r == null || errorPeso) {
    return ValidacionPlanificado.conErrores(
      errorSeries: s == null,
      errorReps: r == null,
      errorPeso: errorPeso,
    );
  }
  return ValidacionPlanificado.valido(series: s, reps: r, pesoKg: pesoKg);
}
