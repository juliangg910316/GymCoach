/// Estado de la pestaña Hoy (spec 003).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entrenamiento_del_dia.dart' as reglas;
import '../../../domain/fechas.dart';
import '../../../domain/models/entrenamiento.dart';
import '../../../domain/models/rutina.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/models/unidades.dart';

part 'entrenamiento_state.freezed.dart';

/// Fase de la carga.
enum EntrenamientoStatus { cargando, listo, error }

/// Estado de la pestaña Hoy: el día mostrado y su entrenamiento.
@freezed
abstract class EntrenamientoState with _$EntrenamientoState {
  const EntrenamientoState._();

  const factory EntrenamientoState({
    @Default(EntrenamientoStatus.cargando) EntrenamientoStatus status,

    /// Día mostrado (fecha local sin hora); `null` antes de la primera
    /// carga.
    DateTime? dia,

    /// Hoy, según el reloj, en la última carga.
    DateTime? hoy,

    /// Lo previsto en la rutina para el día mostrado; `null` si no hay.
    DiaRutina? previsto,

    /// Tipo de la rutina actual; `null` si no hay rutina.
    TipoRutina? tipoRutina,

    /// `true` si el día mostrado tiene entrenamiento guardado.
    @Default(false) bool guardado,

    /// Ejercicios en pantalla: lo guardado o, si no hay, lo previsto.
    @Default(<EjercicioRealizado>[]) List<EjercicioRealizado> ejercicios,

    /// La última vez de cada ejercicio del día, por id de ejercicio.
    @Default(<int, UltimaVez>{}) Map<int, UltimaVez> ultimasVeces,
    @Default(UnidadPeso.kg) UnidadPeso unidadPeso,
  }) = _EntrenamientoState;

  /// `true` si el día mostrado es hoy.
  bool get esHoy => dia != null && hoy != null && diasEntre(dia!, hoy!) == 0;

  /// `true` si se puede pasar al día siguiente (RF-3).
  bool get puedeAvanzar =>
      dia != null && hoy != null && reglas.puedeAvanzar(dia!, hoy: hoy!);

  /// `true` si el día mostrado tiene alguna serie hecha (RF-6).
  bool get entrenado =>
      dia != null &&
      reglas.esDiaEntrenado(Entrenamiento(dia: dia!, ejercicios: ejercicios));
}
