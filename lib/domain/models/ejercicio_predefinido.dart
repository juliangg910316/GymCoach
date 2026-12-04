/// Ejercicios predefinidos que trae la app (anexo de la spec 001).
///
/// El `name` de cada valor es la clave estable que se guarda en la base de
/// datos; su nombre en cada idioma está en los ARB.
library;

import 'grupo_muscular.dart';

/// Ejercicio del catálogo predefinido, con su grupo muscular.
enum EjercicioPredefinido {
  // Pecho
  pressBanca(GrupoMuscular.pecho),
  pressInclinadoMancuernas(GrupoMuscular.pecho),
  aperturasMancuernas(GrupoMuscular.pecho),
  fondosParalelas(GrupoMuscular.pecho),
  flexiones(GrupoMuscular.pecho),
  // Espalda
  dominadas(GrupoMuscular.espalda),
  jalonPecho(GrupoMuscular.espalda),
  remoBarra(GrupoMuscular.espalda),
  remoMancuerna(GrupoMuscular.espalda),
  remoPoleaBaja(GrupoMuscular.espalda),
  // Hombros
  pressMilitar(GrupoMuscular.hombros),
  elevacionesLaterales(GrupoMuscular.hombros),
  elevacionesFrontales(GrupoMuscular.hombros),
  pajaros(GrupoMuscular.hombros),
  // Bíceps
  curlBarra(GrupoMuscular.biceps),
  curlMancuernas(GrupoMuscular.biceps),
  curlMartillo(GrupoMuscular.biceps),
  // Tríceps
  extensionTricepsPolea(GrupoMuscular.triceps),
  pressFrances(GrupoMuscular.triceps),
  extensionTricepsSobreCabeza(GrupoMuscular.triceps),
  // Piernas
  sentadilla(GrupoMuscular.piernas),
  prensaPiernas(GrupoMuscular.piernas),
  pesoMuerto(GrupoMuscular.piernas),
  extensionCuadriceps(GrupoMuscular.piernas),
  curlFemoral(GrupoMuscular.piernas),
  zancadas(GrupoMuscular.piernas),
  elevacionTalones(GrupoMuscular.piernas),
  // Glúteos
  hipThrust(GrupoMuscular.gluteos),
  pesoMuertoRumano(GrupoMuscular.gluteos),
  patadaGluteoPolea(GrupoMuscular.gluteos),
  abduccionCadera(GrupoMuscular.gluteos),
  // Abdomen
  plancha(GrupoMuscular.abdomen),
  crunch(GrupoMuscular.abdomen),
  elevacionPiernasColgado(GrupoMuscular.abdomen),
  ruedaAbdominal(GrupoMuscular.abdomen);

  const EjercicioPredefinido(this.grupo);

  /// Grupo muscular al que pertenece.
  final GrupoMuscular grupo;
}
