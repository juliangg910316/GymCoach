/// Medida corporal de una zona en un día (spec 006).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'zona_medida.dart';

part 'medida.freezed.dart';

/// El valor de una zona en una fecha local sin hora. Hay como mucho una
/// por zona y día, así que la zona y el día son su clave.
@freezed
abstract class Medida with _$Medida {
  const factory Medida({
    required ZonaMedida zona,
    required DateTime dia,

    /// Valor guardado en cm (2 decimales).
    required double valorCm,
  }) = _Medida;
}
