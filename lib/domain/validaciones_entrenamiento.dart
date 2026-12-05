/// Validación de una serie del entrenamiento (RF-15 a RF-17 de la
/// spec 003).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'models/unidades.dart';
import 'unidades.dart';
import 'validaciones_rutina.dart';

part 'validaciones_entrenamiento.freezed.dart';

/// Resultado de validar una serie tal como la escribe el usuario.
@freezed
sealed class ValidacionSerie with _$ValidacionSerie {
  /// Serie válida; el peso ya está en kg.
  const factory ValidacionSerie.valida({
    required double pesoKg,
    required int reps,
  }) = SerieValida;

  /// Hay al menos un error.
  const factory ValidacionSerie.conErrores({
    @Default(false) bool errorPeso,
    @Default(false) bool errorReps,
  }) = SerieConErrores;
}

/// Valida peso (vacío = 0, o de 0 a 1000 en [unidad]) y repeticiones
/// (1–100).
ValidacionSerie validarSerie({
  required String peso,
  required String reps,
  required UnidadPeso unidad,
}) {
  final r = leerEntero(reps, min: 1, max: 100);
  double? pesoKg = 0;
  if (peso.trim().isNotEmpty) {
    final valor = leerNumero(peso);
    pesoKg = valor == null || valor > pesoObjetivoMaximo
        ? null
        : aKg(valor, unidad);
  }
  if (r == null || pesoKg == null) {
    return ValidacionSerie.conErrores(
      errorPeso: pesoKg == null,
      errorReps: r == null,
    );
  }
  return ValidacionSerie.valida(pesoKg: pesoKg, reps: r);
}
