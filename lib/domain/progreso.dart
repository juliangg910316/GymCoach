/// Reglas del progreso por ejercicio (spec 007): 1RM estimado, volumen,
/// ejercicios de peso corporal, récords, gráfica, historial y las series
/// de Hoy que tienen un récord vigente.
///
/// Todo en kg. Las sesiones llegan ordenadas por fecha ascendente.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'entrenamiento_del_dia.dart';
import 'fechas.dart';
import 'models/entrenamiento.dart';
import 'models/sesion_ejercicio.dart';

part 'progreso.freezed.dart';

double _peso(Serie serie) => serie.pesoKg ?? 0;

/// 1RM estimado de [serie] con la fórmula de Epley:
/// `peso × (1 + reps / 30)`, en kg.
double unoRm(Serie serie) => _peso(serie) * (1 + serie.reps / 30);

/// Volumen de [sesion]: suma de `peso × reps` de sus series, en kg.
double volumen(SesionEjercicio sesion) =>
    sesion.series.fold(0, (total, serie) => total + _peso(serie) * serie.reps);

/// Repeticiones sumadas de [sesion].
int repsDeSesion(SesionEjercicio sesion) =>
    sesion.series.fold(0, (total, serie) => total + serie.reps);

/// `true` si hay sesiones y todas sus series tienen peso 0.
bool esDePesoCorporal(List<SesionEjercicio> sesiones) =>
    sesiones.isNotEmpty &&
    sesiones.every((sesion) => sesion.series.every((s) => _peso(s) == 0));

/// Récord de una serie: su día, su posición entre las series hechas del
/// ejercicio ese día ([indice]), la serie y el valor del récord.
@freezed
abstract class RecordSerie with _$RecordSerie {
  const factory RecordSerie({
    required DateTime dia,
    required int indice,
    required Serie serie,
    required double valor,
  }) = _RecordSerie;
}

/// Récord de una sesión: su día y el valor.
@freezed
abstract class RecordSesion with _$RecordSesion {
  const factory RecordSesion({required DateTime dia, required double valor}) =
      _RecordSesion;
}

/// Récords de un ejercicio, con peso o de peso corporal (RF-6, RF-7).
@freezed
sealed class Records with _$Records {
  /// Récords de un ejercicio con peso.
  const factory Records.conPeso({
    required RecordSerie pesoMaximo,
    required RecordSerie mejor1Rm,
    required RecordSesion mayorVolumen,
  }) = RecordsConPeso;

  /// Récords de un ejercicio de peso corporal, en repeticiones.
  const factory Records.pesoCorporal({
    required RecordSerie maxReps,
    required RecordSesion masRepsSesion,
  }) = RecordsPesoCorporal;
}

/// Los récords de las [sesiones], o `null` si no hay ninguna.
///
/// Se recorren de la más antigua a la más reciente y un candidato solo
/// sustituye al récord si lo supera estrictamente: en un empate lo conserva
/// el más antiguo.
Records? calcularRecords(List<SesionEjercicio> sesiones) {
  if (sesiones.isEmpty) return null;
  RecordSerie? pesoMaximo;
  RecordSerie? mejor1Rm;
  RecordSerie? maxReps;
  RecordSesion? mayorVolumen;
  RecordSesion? masRepsSesion;

  for (final sesion in sesiones) {
    for (final (indice, serie) in sesion.series.indexed) {
      RecordSerie record(double valor) => RecordSerie(
        dia: sesion.dia,
        indice: indice,
        serie: serie,
        valor: valor,
      );
      final actual = pesoMaximo;
      if (actual == null ||
          _peso(serie) > _peso(actual.serie) ||
          (_peso(serie) == _peso(actual.serie) &&
              serie.reps > actual.serie.reps)) {
        pesoMaximo = record(_peso(serie));
      }
      final rm = unoRm(serie);
      if (mejor1Rm == null || rm > mejor1Rm.valor) mejor1Rm = record(rm);
      final reps = serie.reps.toDouble();
      if (maxReps == null || reps > maxReps.valor) maxReps = record(reps);
    }
    final vol = volumen(sesion);
    if (mayorVolumen == null || vol > mayorVolumen.valor) {
      mayorVolumen = RecordSesion(dia: sesion.dia, valor: vol);
    }
    final reps = repsDeSesion(sesion).toDouble();
    if (masRepsSesion == null || reps > masRepsSesion.valor) {
      masRepsSesion = RecordSesion(dia: sesion.dia, valor: reps);
    }
  }

  // Cada sesión tiene al menos una serie hecha, así que hay récords.
  if (pesoMaximo == null ||
      mejor1Rm == null ||
      maxReps == null ||
      mayorVolumen == null ||
      masRepsSesion == null) {
    return null;
  }
  return esDePesoCorporal(sesiones)
      ? Records.pesoCorporal(maxReps: maxReps, masRepsSesion: masRepsSesion)
      : Records.conPeso(
          pesoMaximo: pesoMaximo,
          mejor1Rm: mejor1Rm,
          mayorVolumen: mayorVolumen,
        );
}

/// Un punto por sesión para la gráfica (RF-8): el peso máximo de la sesión
/// en kg o, si el ejercicio es de peso corporal, su máximo de repeticiones.
List<({DateTime dia, double valor})> puntosDeProgreso(
  List<SesionEjercicio> sesiones,
) {
  final corporal = esDePesoCorporal(sesiones);
  return [
    for (final sesion in sesiones)
      if (sesion.series.isNotEmpty)
        (
          dia: sesion.dia,
          valor: sesion.series
              .map((s) => corporal ? s.reps.toDouble() : _peso(s))
              .reduce((a, b) => a > b ? a : b),
        ),
  ];
}

/// Las sesiones de la más reciente a la más antigua (RF-11).
List<SesionEjercicio> historialDeProgreso(List<SesionEjercicio> sesiones) =>
    sesiones.reversed.toList();

/// Las [sesiones] del ejercicio [ejercicioId] con la de `delDia.dia`
/// sustituida por lo que hay ahora en [delDia] (D-3 del plan): así los
/// cambios de Hoy cuentan antes de recargar. Si ese día no tiene series
/// hechas del ejercicio, no tiene sesión.
List<SesionEjercicio> conDiaMostrado(
  List<SesionEjercicio> sesiones,
  int ejercicioId,
  Entrenamiento delDia,
) {
  final series = seriesDeUltimaVez(delDia, ejercicioId);
  final resultado = [
    for (final sesion in sesiones)
      if (diasEntre(sesion.dia, delDia.dia) != 0) sesion,
  ];
  if (series.isEmpty) return resultado;
  final posicion = resultado.indexWhere(
    (sesion) => diasEntre(sesion.dia, delDia.dia) < 0,
  );
  resultado.insert(
    posicion == -1 ? resultado.length : posicion,
    SesionEjercicio(dia: delDia.dia, series: series),
  );
  return resultado;
}

/// Las posiciones (ejercicio y serie en [delDia], contando las series sin
/// hacer) de las series que tienen un récord vigente que se marca en Hoy
/// (RF-14 a RF-16): peso máximo o mejor 1RM; en peso corporal, máximo de
/// repeticiones. [historial] tiene las sesiones de cada ejercicio por id.
Set<({int ejercicio, int serie})> seriesConRecord(
  Map<int, List<SesionEjercicio>> historial,
  Entrenamiento delDia,
) {
  final resultado = <({int ejercicio, int serie})>{};
  final ids = {for (final r in delDia.ejercicios) r.ejercicio.id};
  for (final id in ids) {
    final sesiones = conDiaMostrado(historial[id] ?? const [], id, delDia);
    final marcados = switch (calcularRecords(sesiones)) {
      RecordsConPeso(:final pesoMaximo, :final mejor1Rm) => [
        pesoMaximo,
        mejor1Rm,
      ],
      RecordsPesoCorporal(:final maxReps) => [maxReps],
      null => const <RecordSerie>[],
    };
    final indices = {
      for (final r in marcados)
        if (diasEntre(r.dia, delDia.dia) == 0) r.indice,
    };
    if (indices.isEmpty) continue;
    // La k-ésima serie hecha del ejercicio en el día → su posición.
    var k = 0;
    for (final (i, realizado) in delDia.ejercicios.indexed) {
      if (realizado.ejercicio.id != id) continue;
      for (final (j, serie) in realizado.series.indexed) {
        if (!serie.hecha) continue;
        if (indices.contains(k)) resultado.add((ejercicio: i, serie: j));
        k++;
      }
    }
  }
  return resultado;
}
