/// View model de la pestaña Hoy (spec 003): carga el entrenamiento del día
/// mostrado, o lo previsto en la rutina, cambia de día y registra las
/// series, guardando cada cambio al momento (D-2, D-3).
///
/// Las reglas están en `domain/entrenamiento_del_dia.dart`; el Cubit solo
/// las llama y convierte el resultado en estado.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/entrenamiento_repository.dart';
import '../../../data/repositories/preferencias_repository.dart';
import '../../../data/repositories/rutina_repository.dart';
import '../../../domain/entrenamiento_del_dia.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/entrenamiento.dart';
import '../../../domain/models/sesion_ejercicio.dart';
import '../../../domain/validaciones_entrenamiento.dart';
import '../../../utils/result.dart';
import 'entrenamiento_state.dart';

/// Cubit de la pestaña Hoy. Recibe el reloj para fijar "hoy" en los tests.
class EntrenamientoCubit extends Cubit<EntrenamientoState> {
  EntrenamientoCubit({
    required EntrenamientoRepository entrenamientoRepository,
    required RutinaRepository rutinaRepository,
    required PreferenciasRepository preferenciasRepository,
    this._ahora = DateTime.now,
  }) : _entrenamientos = entrenamientoRepository,
       _rutinas = rutinaRepository,
       _preferencias = preferenciasRepository,
       super(const EntrenamientoState());

  final EntrenamientoRepository _entrenamientos;
  final RutinaRepository _rutinas;
  final PreferenciasRepository _preferencias;
  final DateTime Function() _ahora;

  /// Último guardado en curso: el siguiente espera a que termine (D-3).
  Future<Object?> _cola = Future<Object?>.value();

  /// Contador de las claves locales de ejercicios y series (D-8).
  var _siguienteClave = 0;

  /// Carga el día mostrado (hoy en la primera carga) con lo guardado o lo
  /// previsto (RF-7 a RF-10). Recargar conserva el día.
  Future<void> cargar() async {
    final hoy = soloFecha(_ahora());
    final anterior = state.dia;
    final dia = anterior == null || diasEntre(anterior, hoy) < 0
        ? hoy
        : anterior;
    if (state.status != EntrenamientoStatus.listo || state.dia != dia) {
      emit(state.copyWith(status: EntrenamientoStatus.cargando, dia: dia));
    }

    final (guardado, rutina, preferencias) = (
      await _entrenamientos.obtener(dia),
      await _rutinas.obtener(),
      await _preferencias.obtener(),
    );
    if (isClosed) return;
    switch ((guardado, rutina, preferencias)) {
      case (
        Ok(value: final guardado),
        Ok(value: final rutina),
        Ok(value: final preferencias),
      ):
        final previsto = previstoPara(rutina, dia);
        final ejercicios =
            guardado?.ejercicios ??
            (previsto == null
                ? <EjercicioRealizado>[]
                : desdePrevisto(previsto));
        final ultimasVeces = await _ultimasVeces(ejercicios, dia);
        final sesiones = await _sesiones(ejercicios);
        if (isClosed) return;
        emit(
          EntrenamientoState(
            clavesEjercicio: [for (final _ in ejercicios) _siguienteClave++],
            clavesSerie: [
              for (final e in ejercicios)
                [for (final _ in e.series) _siguienteClave++],
            ],
            status: EntrenamientoStatus.listo,
            dia: dia,
            hoy: hoy,
            previsto: previsto,
            tipoRutina: rutina?.tipo,
            guardado: guardado != null,
            ejercicios: ejercicios,
            ultimasVeces: ultimasVeces,
            historialRecords: sesiones ?? const {},
            conRecords: sesiones != null,
            unidadPeso: preferencias.unidadPeso,
          ),
        );
      default:
        emit(state.copyWith(status: EntrenamientoStatus.error, hoy: hoy));
    }
  }

  /// Muestra [fecha], o hoy si [fecha] es posterior (RF-3 a RF-5).
  Future<void> irA(DateTime fecha) async {
    final hoy = soloFecha(_ahora());
    final dia = soloFecha(fecha);
    emit(state.copyWith(dia: diasEntre(dia, hoy) < 0 ? hoy : dia));
    await cargar();
  }

  /// Las últimas veces de [ejercicios]; si fallan, ninguna: no impiden
  /// registrar (plan §4.5).
  Future<Map<int, UltimaVez>> _ultimasVeces(
    List<EjercicioRealizado> ejercicios,
    DateTime dia,
  ) async {
    if (ejercicios.isEmpty) return const {};
    final resultado = await _entrenamientos.ultimasVeces(
      ejercicioIds: [for (final e in ejercicios) e.ejercicio.id],
      antesDe: dia,
    );
    return switch (resultado) {
      Ok(:final value) => value,
      Error() => const {},
    };
  }

  /// Las sesiones de [ejercicios] para los récords, o `null` si fallan: no
  /// impiden registrar (spec 007, RF-19).
  Future<Map<int, List<SesionEjercicio>>?> _sesiones(
    List<EjercicioRealizado> ejercicios,
  ) async {
    if (ejercicios.isEmpty) return const {};
    final resultado = await _entrenamientos.sesiones(
      ejercicioIds: [for (final e in ejercicios) e.ejercicio.id],
    );
    return switch (resultado) {
      Ok(:final value) => value,
      Error() => null,
    };
  }

  /// Marca o desmarca una serie. Se da por hecha solo cuando se ha
  /// guardado (RF-12, RF-13, RF-30, D-9). Con valores no válidos no se
  /// puede marcar (RF-15).
  Future<void> marcar(int ejercicio, int serie, {required bool hecha}) async {
    final clave = state.clavesSerie[ejercicio][serie];
    if (state.errores.containsKey(clave)) return;
    final nuevos = _conSerie(
      state.ejercicios,
      ejercicio,
      serie,
      (s) => s.copyWith(hecha: hecha),
    );
    final dia = state.dia;
    if (dia == null) return;
    final resultado = await _encolar(
      Entrenamiento(dia: dia, ejercicios: nuevos),
    );
    if (isClosed || state.dia != dia) return;
    switch (resultado) {
      case Ok():
        final (i, j) = _posicion(clave) ?? (-1, -1);
        if (i < 0) return;
        emit(
          state.copyWith(
            ejercicios: _conSerie(
              state.ejercicios,
              i,
              j,
              (s) => s.copyWith(hecha: hecha),
            ),
            guardado: true,
            falloGuardar: false,
          ),
        );
      case Error():
        emit(state.copyWith(falloGuardar: true));
    }
  }

  /// Valida y guarda el peso y las repeticiones escritos en una serie
  /// (RF-14 a RF-17). Con valores no válidos no guarda y marca el error.
  Future<void> cambiarValores(
    int ejercicio,
    int serie, {
    required String peso,
    required String reps,
  }) async {
    final clave = state.clavesSerie[ejercicio][serie];
    final validacion = validarSerie(
      peso: peso,
      reps: reps,
      unidad: state.unidadPeso,
    );
    switch (validacion) {
      case SerieConErrores():
        emit(state.copyWith(errores: {...state.errores, clave: validacion}));
      case SerieValida(:final pesoKg, :final reps):
        final errores = {...state.errores}..remove(clave);
        final actual = state.ejercicios[ejercicio].series[serie];
        if ((actual.pesoKg ?? 0) == pesoKg && actual.reps == reps) {
          emit(state.copyWith(errores: errores));
          return;
        }
        emit(state.copyWith(errores: errores));
        await _cambiar(
          ejercicios: _conSerie(
            state.ejercicios,
            ejercicio,
            serie,
            (s) => s.copyWith(pesoKg: pesoKg, reps: reps),
          ),
        );
    }
  }

  /// Añade al ejercicio una copia de su última serie, sin hacer, hasta 10
  /// (RF-18).
  Future<void> anadirSerie(int ejercicio) async {
    if (!state.puedeAnadirSerie(ejercicio)) return;
    final series = state.ejercicios[ejercicio].series;
    await _cambiar(
      ejercicios: [
        for (final (i, e) in state.ejercicios.indexed)
          i == ejercicio
              ? e.copyWith(series: [...series, serieNueva(series)])
              : e,
      ],
      clavesSerie: [
        for (final (i, claves) in state.clavesSerie.indexed)
          i == ejercicio ? ([...claves, _siguienteClave++]) : claves,
      ],
    );
  }

  /// Quita una serie sin hacer; una hecha no se quita (RF-19).
  Future<void> quitarSerie(int ejercicio, int serie) async {
    if (state.ejercicios[ejercicio].series[serie].hecha) return;
    final clave = state.clavesSerie[ejercicio][serie];
    await _cambiar(
      ejercicios: [
        for (final (i, e) in state.ejercicios.indexed)
          i == ejercicio
              ? e.copyWith(series: [...e.series]..removeAt(serie))
              : e,
      ],
      clavesSerie: [
        for (final (i, claves) in state.clavesSerie.indexed)
          i == ejercicio ? ([...claves]..removeAt(serie)) : claves,
      ],
      errores: {...state.errores}..remove(clave),
    );
  }

  /// Añade [ejercicio] al final con 3 series de 10 repeticiones sin peso,
  /// hasta 20 ejercicios, y busca su última vez (RF-20, RF-21, RF-24).
  Future<void> anadirEjercicio(Ejercicio ejercicio) async {
    if (!state.puedeAnadirEjercicio) return;
    final dia = state.dia;
    if (dia == null) return;
    final series = [for (var i = 0; i < 3; i++) serieNueva(const [])];
    final guardado = _cambiar(
      ejercicios: [
        ...state.ejercicios,
        EjercicioRealizado(ejercicio: ejercicio, series: series),
      ],
      clavesEjercicio: [...state.clavesEjercicio, _siguienteClave++],
      clavesSerie: [
        ...state.clavesSerie,
        [for (final _ in series) _siguienteClave++],
      ],
    );
    if (!state.ultimasVeces.containsKey(ejercicio.id)) {
      final ultimas = await _ultimasVeces([
        EjercicioRealizado(ejercicio: ejercicio),
      ], dia);
      if (!isClosed && state.dia == dia && ultimas.isNotEmpty) {
        emit(state.copyWith(ultimasVeces: {...state.ultimasVeces, ...ultimas}));
      }
    }
    if (state.conRecords && !state.historialRecords.containsKey(ejercicio.id)) {
      final sesiones = await _sesiones([
        EjercicioRealizado(ejercicio: ejercicio),
      ]);
      if (!isClosed && state.dia == dia && sesiones != null) {
        emit(
          state.copyWith(
            historialRecords: {...state.historialRecords, ...sesiones},
          ),
        );
      }
    }
    await guardado;
  }

  /// Quita el ejercicio [ejercicio]. La pantalla ya ha pedido confirmación
  /// si tenía series hechas (RF-22). Si el día queda vacío, sigue guardado
  /// y vacío (RF-23).
  Future<void> quitarEjercicio(int ejercicio) async {
    final clavesQuitadas = state.clavesSerie[ejercicio];
    await _cambiar(
      ejercicios: [...state.ejercicios]..removeAt(ejercicio),
      clavesEjercicio: [...state.clavesEjercicio]..removeAt(ejercicio),
      clavesSerie: [...state.clavesSerie]..removeAt(ejercicio),
      errores: {...state.errores}
        ..removeWhere((clave, _) => clavesQuitadas.contains(clave)),
    );
  }

  /// Aplica un cambio en pantalla y lo guarda. Si falla el guardado, el
  /// cambio se conserva y se reintenta con el siguiente (RF-30, D-9).
  Future<void> _cambiar({
    required List<EjercicioRealizado> ejercicios,
    List<int>? clavesEjercicio,
    List<List<int>>? clavesSerie,
    Map<int, SerieConErrores>? errores,
  }) async {
    final dia = state.dia;
    if (dia == null) return;
    emit(
      state.copyWith(
        ejercicios: ejercicios,
        clavesEjercicio: clavesEjercicio ?? state.clavesEjercicio,
        clavesSerie: clavesSerie ?? state.clavesSerie,
        errores: errores ?? state.errores,
      ),
    );
    final resultado = await _encolar(
      Entrenamiento(dia: dia, ejercicios: ejercicios),
    );
    if (isClosed || state.dia != dia) return;
    emit(switch (resultado) {
      Ok() => state.copyWith(guardado: true, falloGuardar: false),
      Error() => state.copyWith(falloGuardar: true),
    });
  }

  /// Guarda [entrenamiento] cuando haya terminado el guardado anterior.
  Future<Result<void>> _encolar(Entrenamiento entrenamiento) {
    final resultado = _cola.then((_) => _entrenamientos.guardar(entrenamiento));
    _cola = resultado;
    return resultado;
  }

  /// Posición (ejercicio, serie) de la serie con clave [clave].
  (int, int)? _posicion(int clave) {
    for (final (i, claves) in state.clavesSerie.indexed) {
      final j = claves.indexOf(clave);
      if (j >= 0) return (i, j);
    }
    return null;
  }

  /// [ejercicios] con la serie [serie] del ejercicio [ejercicio] cambiada.
  static List<EjercicioRealizado> _conSerie(
    List<EjercicioRealizado> ejercicios,
    int ejercicio,
    int serie,
    Serie Function(Serie) cambio,
  ) => [
    for (final (i, e) in ejercicios.indexed)
      i == ejercicio
          ? e.copyWith(
              series: [
                for (final (j, s) in e.series.indexed)
                  j == serie ? cambio(s) : s,
              ],
            )
          : e,
  ];
}
