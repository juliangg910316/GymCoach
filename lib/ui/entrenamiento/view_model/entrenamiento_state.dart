/// Estado de la pestaña Hoy (spec 003).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entrenamiento_del_dia.dart' as reglas;
import '../../../domain/fechas.dart';
import '../../../domain/models/entrenamiento.dart';
import '../../../domain/models/rutina.dart';
import '../../../domain/models/sesion_ejercicio.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/progreso.dart' as progreso;
import '../../../domain/validaciones_entrenamiento.dart';
import '../../../domain/validaciones_rutina.dart' show maxEjerciciosPorDia;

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

    /// Sesiones de cada ejercicio del día, por id, para los récords
    /// (spec 007, D-3).
    @Default(<int, List<SesionEjercicio>>{})
    Map<int, List<SesionEjercicio>> historialRecords,

    /// `false` si no se pudieron cargar las sesiones: Hoy funciona sin
    /// distintivos (RF-19).
    @Default(false) bool conRecords,
    @Default(UnidadPeso.kg) UnidadPeso unidadPeso,

    /// Clave local estable de cada ejercicio, en el orden de [ejercicios]
    /// (no se guarda; sirve para las `Key` de los widgets, D-8).
    @Default(<int>[]) List<int> clavesEjercicio,

    /// Clave local estable de cada serie, por ejercicio.
    @Default(<List<int>>[]) List<List<int>> clavesSerie,

    /// Errores de las series con valores no válidos, por clave de serie.
    @Default(<int, SerieConErrores>{}) Map<int, SerieConErrores> errores,

    /// `true` si falló el último guardado (RF-30).
    @Default(false) bool falloGuardar,
  }) = _EntrenamientoState;

  /// `true` si el día mostrado es hoy.
  bool get esHoy => dia != null && hoy != null && diasEntre(dia!, hoy!) == 0;

  /// `true` si se puede pasar al día siguiente (RF-3).
  bool get puedeAvanzar =>
      dia != null && hoy != null && reglas.puedeAvanzar(dia!, hoy: hoy!);

  /// Errores de la serie [serie] del ejercicio [ejercicio], o `null`.
  SerieConErrores? errorEn(int ejercicio, int serie) =>
      errores[clavesSerie[ejercicio][serie]];

  /// `true` si al ejercicio [ejercicio] se le puede añadir una serie
  /// (RF-18).
  bool puedeAnadirSerie(int ejercicio) =>
      ejercicios[ejercicio].series.length < reglas.maxSeriesPorEjercicio;

  /// `true` si se puede añadir otro ejercicio al día (RF-20).
  bool get puedeAnadirEjercicio => ejercicios.length < maxEjerciciosPorDia;

  /// Posiciones de las series que tienen un récord vigente, con lo que hay
  /// ahora en pantalla (spec 007, RF-14 a RF-16).
  Set<({int ejercicio, int serie})> get seriesConRecord =>
      conRecords && dia != null
      ? progreso.seriesConRecord(
          historialRecords,
          Entrenamiento(dia: dia!, ejercicios: ejercicios),
        )
      : const {};

  /// `true` si el día mostrado tiene alguna serie hecha (RF-6).
  bool get entrenado =>
      dia != null &&
      reglas.esDiaEntrenado(Entrenamiento(dia: dia!, ejercicios: ejercicios));
}
