/// Nombres visibles de los datos del dominio (grupos musculares y
/// ejercicios predefinidos), sacados de los ARB del idioma activo.
library;

import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/ejercicio_predefinido.dart';
import '../../../domain/models/grupo_muscular.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../l10n/app_localizations.dart';

/// Nombre del grupo muscular [grupo] en el idioma de [l10n].
String nombreGrupo(AppLocalizations l10n, GrupoMuscular grupo) =>
    switch (grupo) {
      GrupoMuscular.pecho => l10n.grupoPecho,
      GrupoMuscular.espalda => l10n.grupoEspalda,
      GrupoMuscular.hombros => l10n.grupoHombros,
      GrupoMuscular.biceps => l10n.grupoBiceps,
      GrupoMuscular.triceps => l10n.grupoTriceps,
      GrupoMuscular.piernas => l10n.grupoPiernas,
      GrupoMuscular.gluteos => l10n.grupoGluteos,
      GrupoMuscular.abdomen => l10n.grupoAbdomen,
    };

/// Nombre del ejercicio predefinido [ejercicio] en el idioma de [l10n].
String nombrePredefinido(
  AppLocalizations l10n,
  EjercicioPredefinido ejercicio,
) => switch (ejercicio) {
  EjercicioPredefinido.pressBanca => l10n.ejercicioPressBanca,
  EjercicioPredefinido.pressInclinadoMancuernas =>
    l10n.ejercicioPressInclinadoMancuernas,
  EjercicioPredefinido.aperturasMancuernas => l10n.ejercicioAperturasMancuernas,
  EjercicioPredefinido.fondosParalelas => l10n.ejercicioFondosParalelas,
  EjercicioPredefinido.flexiones => l10n.ejercicioFlexiones,
  EjercicioPredefinido.dominadas => l10n.ejercicioDominadas,
  EjercicioPredefinido.jalonPecho => l10n.ejercicioJalonPecho,
  EjercicioPredefinido.remoBarra => l10n.ejercicioRemoBarra,
  EjercicioPredefinido.remoMancuerna => l10n.ejercicioRemoMancuerna,
  EjercicioPredefinido.remoPoleaBaja => l10n.ejercicioRemoPoleaBaja,
  EjercicioPredefinido.pressMilitar => l10n.ejercicioPressMilitar,
  EjercicioPredefinido.elevacionesLaterales =>
    l10n.ejercicioElevacionesLaterales,
  EjercicioPredefinido.elevacionesFrontales =>
    l10n.ejercicioElevacionesFrontales,
  EjercicioPredefinido.pajaros => l10n.ejercicioPajaros,
  EjercicioPredefinido.curlBarra => l10n.ejercicioCurlBarra,
  EjercicioPredefinido.curlMancuernas => l10n.ejercicioCurlMancuernas,
  EjercicioPredefinido.curlMartillo => l10n.ejercicioCurlMartillo,
  EjercicioPredefinido.extensionTricepsPolea =>
    l10n.ejercicioExtensionTricepsPolea,
  EjercicioPredefinido.pressFrances => l10n.ejercicioPressFrances,
  EjercicioPredefinido.extensionTricepsSobreCabeza =>
    l10n.ejercicioExtensionTricepsSobreCabeza,
  EjercicioPredefinido.sentadilla => l10n.ejercicioSentadilla,
  EjercicioPredefinido.prensaPiernas => l10n.ejercicioPrensaPiernas,
  EjercicioPredefinido.pesoMuerto => l10n.ejercicioPesoMuerto,
  EjercicioPredefinido.extensionCuadriceps => l10n.ejercicioExtensionCuadriceps,
  EjercicioPredefinido.curlFemoral => l10n.ejercicioCurlFemoral,
  EjercicioPredefinido.zancadas => l10n.ejercicioZancadas,
  EjercicioPredefinido.elevacionTalones => l10n.ejercicioElevacionTalones,
  EjercicioPredefinido.hipThrust => l10n.ejercicioHipThrust,
  EjercicioPredefinido.pesoMuertoRumano => l10n.ejercicioPesoMuertoRumano,
  EjercicioPredefinido.patadaGluteoPolea => l10n.ejercicioPatadaGluteoPolea,
  EjercicioPredefinido.abduccionCadera => l10n.ejercicioAbduccionCadera,
  EjercicioPredefinido.plancha => l10n.ejercicioPlancha,
  EjercicioPredefinido.crunch => l10n.ejercicioCrunch,
  EjercicioPredefinido.elevacionPiernasColgado =>
    l10n.ejercicioElevacionPiernasColgado,
  EjercicioPredefinido.ruedaAbdominal => l10n.ejercicioRuedaAbdominal,
};

/// Nombres de todos los ejercicios predefinidos en el idioma de [l10n].
Map<EjercicioPredefinido, String> nombresPredefinidos(AppLocalizations l10n) =>
    {
      for (final ejercicio in EjercicioPredefinido.values)
        ejercicio: nombrePredefinido(l10n, ejercicio),
    };

/// Nombre del día de la semana [diaSemana] (1 = lunes … 7 = domingo).
String nombreDiaSemana(AppLocalizations l10n, int diaSemana) =>
    switch (diaSemana) {
      DateTime.monday => l10n.diaLunes,
      DateTime.tuesday => l10n.diaMartes,
      DateTime.wednesday => l10n.diaMiercoles,
      DateTime.thursday => l10n.diaJueves,
      DateTime.friday => l10n.diaViernes,
      DateTime.saturday => l10n.diaSabado,
      _ => l10n.diaDomingo,
    };

/// Nombre del tipo de rutina [tipo].
String nombreTipoRutina(AppLocalizations l10n, TipoRutina tipo) =>
    switch (tipo) {
      TipoRutina.semanal => l10n.rutinaTipoSemanal,
      TipoRutina.mensual => l10n.rutinaTipoMensual,
    };

/// Nombre visible de [ejercicio]: el traducido si es predefinido, o el
/// escrito por el usuario si es propio.
String nombreEjercicio(AppLocalizations l10n, Ejercicio ejercicio) =>
    switch (ejercicio) {
      Predefinido(:final tipo) => nombrePredefinido(l10n, tipo),
      Propio(:final nombre) => nombre,
    };
