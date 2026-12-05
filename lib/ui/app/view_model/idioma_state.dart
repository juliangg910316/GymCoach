/// Estado del idioma de la app.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/idioma.dart';

part 'idioma_state.freezed.dart';

/// Fase de la carga del idioma al abrir la app.
enum IdiomaStatus { cargando, listo }

/// Idioma elegido y si falló el último guardado.
@freezed
abstract class IdiomaState with _$IdiomaState {
  const factory IdiomaState({
    @Default(IdiomaStatus.cargando) IdiomaStatus status,
    @Default(Idioma.sistema) Idioma idioma,
    @Default(false) bool falloGuardar,
  }) = _IdiomaState;
}
