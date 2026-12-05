/// Reglas del entrenamiento de un día (spec 003): lo previsto para una
/// fecha, día entrenado, series nuevas, la última vez y el cambio de día.
///
/// Todas reciben la fecha (y "hoy") como parámetro.
library;

import 'ciclo.dart';
import 'fechas.dart';
import 'models/entrenamiento.dart';
import 'models/rutina.dart';

/// Máximo de series de un ejercicio (RF-18).
const maxSeriesPorEjercicio = 10;

/// Repeticiones de una serie nueva sin serie anterior (RF-18, RF-20).
const repsPorDefecto = 10;

/// Lo previsto en [rutina] para [dia]: el día de la rutina, o `null` si no
/// hay rutina, si aún no había empezado o si ese día es de descanso.
DiaRutina? previstoPara(Rutina? rutina, DateTime dia) {
  if (rutina == null) return null;
  final semana = semanaDelCiclo(
    inicio: rutina.fechaInicio,
    tipo: rutina.tipo,
    hoy: dia,
  );
  if (semana == null) return null;
  final previsto = rutina.dia(semana, dia.weekday);
  return previsto.esDescanso ? null : previsto;
}

/// Los ejercicios de lo previsto, cada uno con tantas series sin hacer como
/// las planificadas, con las repeticiones y el peso objetivo (RF-7).
List<EjercicioRealizado> desdePrevisto(DiaRutina previsto) => [
  for (final planificado in previsto.ejercicios)
    EjercicioRealizado(
      ejercicio: planificado.ejercicio,
      series: List.filled(
        planificado.series,
        Serie(
          pesoKg: planificado.pesoObjetivoKg,
          reps: planificado.repsObjetivo,
        ),
      ),
    ),
];

/// `true` si [entrenamiento] tiene al menos una serie hecha.
bool esDiaEntrenado(Entrenamiento? entrenamiento) =>
    entrenamiento?.ejercicios.any((e) => e.series.any((s) => s.hecha)) ?? false;

/// Serie que se añade al final de [series]: copia de la última, sin hacer,
/// o 10 repeticiones sin peso si no hay ninguna (RF-18).
Serie serieNueva(List<Serie> series) => series.isEmpty
    ? const Serie(reps: repsPorDefecto)
    : series.last.copyWith(hecha: false);

/// Series hechas del ejercicio [ejercicioId] en [entrenamiento], de todas
/// sus apariciones y en orden (RF-24).
List<Serie> seriesDeUltimaVez(Entrenamiento entrenamiento, int ejercicioId) => [
  for (final realizado in entrenamiento.ejercicios)
    if (realizado.ejercicio.id == ejercicioId)
      for (final serie in realizado.series)
        if (serie.hecha) serie,
];

/// `true` si se puede pasar al día siguiente de [dia]: no se muestran días
/// futuros (RF-3).
bool puedeAvanzar(DateTime dia, {required DateTime hoy}) =>
    diasEntre(dia, hoy) > 0;
