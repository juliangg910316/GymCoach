/// Registro del peso corporal de un día (spec 005).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'registro_peso.freezed.dart';

/// Un peso en una fecha local sin hora. Hay como mucho uno por día, así que
/// el día es su clave.
@freezed
abstract class RegistroPeso with _$RegistroPeso {
  const factory RegistroPeso({
    required DateTime dia,

    /// Peso guardado en kg (2 decimales).
    required double pesoKg,
  }) = _RegistroPeso;
}
