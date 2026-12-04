/// Estado de la pantalla de ajustes.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/preferencias.dart';

part 'ajustes_state.freezed.dart';

/// Fase de carga de los ajustes.
enum AjustesStatus { loading, ready, error }

/// Estado de los ajustes: preferencias y si falló el último guardado.
@freezed
abstract class AjustesState with _$AjustesState {
  const factory AjustesState({
    @Default(AjustesStatus.loading) AjustesStatus status,
    @Default(Preferencias()) Preferencias preferencias,
    @Default(false) bool falloGuardar,
  }) = _AjustesState;
}
