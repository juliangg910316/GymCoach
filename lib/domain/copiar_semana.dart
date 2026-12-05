/// Copia de una semana de la rutina en otra (RF-22 y RF-23 de la
/// spec 002).
library;

import 'models/rutina.dart';

/// `true` si la [semana] tiene algún día de entrenamiento.
bool semanaTieneEntrenamiento(List<DiaRutina> dias, int semana) =>
    dias.any((d) => d.semana == semana && !d.esDescanso);

/// Los días de entrenamiento de [origen] copiados en [destino] (sin ids).
/// Lo que hubiera en [destino] no se conserva.
List<DiaRutina> copiarSemana(
  List<DiaRutina> dias, {
  required int origen,
  required int destino,
}) => [
  for (final dia in dias)
    if (dia.semana == origen && !dia.esDescanso)
      dia.copyWith(id: null, semana: destino),
];
