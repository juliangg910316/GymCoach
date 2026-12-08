// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'GymCoach';

  @override
  String get navEjercicios => 'Exercises';

  @override
  String get navAjustes => 'Settings';

  @override
  String get comunGuardar => 'Save';

  @override
  String get comunBorrar => 'Delete';

  @override
  String get comunCancelar => 'Cancel';

  @override
  String get comunErrorGuardar => 'Couldn\'t save. Please try again.';

  @override
  String get comunErrorBorrar => 'Couldn\'t delete. Please try again.';

  @override
  String get comunErrorCargar => 'Couldn\'t load the data.';

  @override
  String get comunReintentar => 'Try again';

  @override
  String get ejerciciosBuscar => 'Search exercise';

  @override
  String get ejerciciosFiltroTodos => 'All';

  @override
  String get ejerciciosEtiquetaPropio => 'Custom';

  @override
  String get ejerciciosAnadir => 'Add exercise';

  @override
  String get ejerciciosSinResultados =>
      'No matching exercises. Change your search or add your own.';

  @override
  String get ejercicioFormTituloNuevo => 'New exercise';

  @override
  String get ejercicioFormTituloEditar => 'Edit exercise';

  @override
  String get ejercicioFormNombre => 'Name';

  @override
  String get ejercicioFormGrupo => 'Muscle group';

  @override
  String get ejercicioFormErrorNombreVacio => 'Enter a name';

  @override
  String get ejercicioFormErrorNombreLargo => '40 characters max';

  @override
  String get ejercicioFormErrorNombreRepetido =>
      'An exercise with that name already exists';

  @override
  String get ejercicioFormErrorGrupo => 'Choose a muscle group';

  @override
  String ejercicioBorrarTitulo(String nombre) {
    return 'Delete \"$nombre\"?';
  }

  @override
  String get ejercicioBorrarAvisoEnUso =>
      'It\'s used in your routine or history: it will no longer appear in the catalog, but it will be kept in your history.';

  @override
  String get ajustesUnidadPeso => 'Weight';

  @override
  String get ajustesUnidadMedida => 'Measurements';

  @override
  String get unidadKg => 'kg';

  @override
  String get unidadLb => 'lb';

  @override
  String get unidadCm => 'cm';

  @override
  String get unidadIn => 'in';

  @override
  String get grupoPecho => 'Chest';

  @override
  String get grupoEspalda => 'Back';

  @override
  String get grupoHombros => 'Shoulders';

  @override
  String get grupoBiceps => 'Biceps';

  @override
  String get grupoTriceps => 'Triceps';

  @override
  String get grupoPiernas => 'Legs';

  @override
  String get grupoGluteos => 'Glutes';

  @override
  String get grupoAbdomen => 'Abs';

  @override
  String get ejercicioPressBanca => 'Bench press';

  @override
  String get ejercicioPressInclinadoMancuernas => 'Incline dumbbell press';

  @override
  String get ejercicioAperturasMancuernas => 'Dumbbell fly';

  @override
  String get ejercicioFondosParalelas => 'Dips';

  @override
  String get ejercicioFlexiones => 'Push-up';

  @override
  String get ejercicioDominadas => 'Pull-up';

  @override
  String get ejercicioJalonPecho => 'Lat pulldown';

  @override
  String get ejercicioRemoBarra => 'Barbell row';

  @override
  String get ejercicioRemoMancuerna => 'One-arm dumbbell row';

  @override
  String get ejercicioRemoPoleaBaja => 'Seated cable row';

  @override
  String get ejercicioPressMilitar => 'Overhead press';

  @override
  String get ejercicioElevacionesLaterales => 'Lateral raise';

  @override
  String get ejercicioElevacionesFrontales => 'Front raise';

  @override
  String get ejercicioPajaros => 'Rear delt fly';

  @override
  String get ejercicioCurlBarra => 'Barbell curl';

  @override
  String get ejercicioCurlMancuernas => 'Dumbbell curl';

  @override
  String get ejercicioCurlMartillo => 'Hammer curl';

  @override
  String get ejercicioExtensionTricepsPolea => 'Triceps pushdown';

  @override
  String get ejercicioPressFrances => 'Skull crusher';

  @override
  String get ejercicioExtensionTricepsSobreCabeza =>
      'Overhead triceps extension';

  @override
  String get ejercicioSentadilla => 'Back squat';

  @override
  String get ejercicioPrensaPiernas => 'Leg press';

  @override
  String get ejercicioPesoMuerto => 'Deadlift';

  @override
  String get ejercicioExtensionCuadriceps => 'Leg extension';

  @override
  String get ejercicioCurlFemoral => 'Leg curl';

  @override
  String get ejercicioZancadas => 'Lunge';

  @override
  String get ejercicioElevacionTalones => 'Standing calf raise';

  @override
  String get ejercicioHipThrust => 'Hip thrust';

  @override
  String get ejercicioPesoMuertoRumano => 'Romanian deadlift';

  @override
  String get ejercicioPatadaGluteoPolea => 'Cable glute kickback';

  @override
  String get ejercicioAbduccionCadera => 'Hip abduction machine';

  @override
  String get ejercicioPlancha => 'Plank';

  @override
  String get ejercicioCrunch => 'Crunch';

  @override
  String get ejercicioElevacionPiernasColgado => 'Hanging leg raise';

  @override
  String get ejercicioRuedaAbdominal => 'Ab wheel rollout';

  @override
  String get navRutina => 'Routine';

  @override
  String get comunAceptar => 'OK';

  @override
  String get comunDescartarCambios => 'Discard changes?';

  @override
  String get comunDescartar => 'Discard';

  @override
  String get rutinaSinRutina =>
      'You don\'t have a routine yet. Create one to plan your workouts.';

  @override
  String get rutinaCrear => 'Create routine';

  @override
  String get rutinaMenuEditar => 'Edit routine';

  @override
  String get rutinaMenuNueva => 'New routine';

  @override
  String get rutinaMenuBorrar => 'Delete routine';

  @override
  String rutinaConfirmarNueva(String nombre) {
    return 'The routine \"$nombre\" will be replaced. Your logged workouts won\'t be deleted.';
  }

  @override
  String rutinaConfirmarBorrar(String nombre) {
    return 'Delete the routine \"$nombre\"? Your logged workouts won\'t be deleted.';
  }

  @override
  String get rutinaCopiarSemana => 'Copy previous week';

  @override
  String rutinaConfirmarCopia(int n) {
    return 'Week $n will be replaced.';
  }

  @override
  String get rutinaErrorCopiar => 'Couldn\'t copy the week. Please try again.';

  @override
  String get rutinaTipoSemanal => 'Weekly';

  @override
  String get rutinaTipoMensual => 'Monthly (4 weeks)';

  @override
  String rutinaSemana(int n) {
    return 'Week $n';
  }

  @override
  String get rutinaHoy => 'Today';

  @override
  String rutinaEmpieza(String fecha) {
    return 'Starts on $fecha';
  }

  @override
  String get rutinaDescanso => 'Rest';

  @override
  String rutinaNumEjercicios(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercises',
      one: '1 exercise',
    );
    return '$_temp0';
  }

  @override
  String get diaLunes => 'Monday';

  @override
  String get diaMartes => 'Tuesday';

  @override
  String get diaMiercoles => 'Wednesday';

  @override
  String get diaJueves => 'Thursday';

  @override
  String get diaViernes => 'Friday';

  @override
  String get diaSabado => 'Saturday';

  @override
  String get diaDomingo => 'Sunday';

  @override
  String get rutinaFormTituloNueva => 'New routine';

  @override
  String get rutinaFormTituloEditar => 'Edit routine';

  @override
  String get rutinaFormNombre => 'Name';

  @override
  String get rutinaFormTipo => 'Type';

  @override
  String get rutinaFormFechaInicio => 'Start date';

  @override
  String diaRutinaTitulo(String dia, int n) {
    return '$dia · Week $n';
  }

  @override
  String get diaRutinaNombre => 'Day name (optional)';

  @override
  String get diaRutinaAnadir => 'Add exercise';

  @override
  String get diaRutinaSeries => 'Sets';

  @override
  String get diaRutinaReps => 'Reps';

  @override
  String get diaRutinaPeso => 'Target weight';

  @override
  String diaRutinaResumen(int series, int reps) {
    return '$series × $reps';
  }

  @override
  String diaRutinaResumenConPeso(int series, int reps, String peso) {
    return '$series × $reps · $peso';
  }

  @override
  String get diaRutinaErrorSeries => 'Between 1 and 10';

  @override
  String get diaRutinaErrorReps => 'Between 1 and 100';

  @override
  String get diaRutinaErrorPeso => 'Invalid weight';

  @override
  String get diaRutinaQuitar => 'Remove';

  @override
  String get selectorEjercicioTitulo => 'Choose exercise';

  @override
  String get ajustesIdioma => 'Language';

  @override
  String get ajustesIdiomaSistema => 'System language';

  @override
  String get idiomaEspanol => 'Español';

  @override
  String get idiomaPortugues => 'Português';

  @override
  String get idiomaIngles => 'English';

  @override
  String get navHoy => 'Today';

  @override
  String hoyCabeceraHoy(String fecha) {
    return 'Today · $fecha';
  }

  @override
  String get hoyVolverHoy => 'Today';

  @override
  String get hoyDiaAnterior => 'Previous day';

  @override
  String get hoyDiaSiguiente => 'Next day';

  @override
  String hoyNombreYSemana(String nombre, int n) {
    return '$nombre · Week $n';
  }

  @override
  String get hoyEntrenado => 'Done';

  @override
  String get hoySinRutina =>
      'You don\'t have a routine yet. Add exercises to log your workout.';

  @override
  String get hoyDescanso => 'Rest day. If you train anyway, add an exercise.';

  @override
  String get hoySinEjercicios => 'There are no exercises in this workout.';

  @override
  String get hoyColSerie => 'Set';

  @override
  String get hoyColPeso => 'Weight';

  @override
  String get hoyColReps => 'Reps';

  @override
  String get hoyAnadirSerie => 'Add set';

  @override
  String hoySerieHecha(int n) {
    return 'Set $n done';
  }

  @override
  String hoyQuitarSerie(int n) {
    return 'Remove set $n';
  }

  @override
  String get hoyQuitarEjercicio => 'Remove exercise';

  @override
  String hoyConfirmarQuitar(String ejercicio) {
    return 'Remove \"$ejercicio\" and its completed sets?';
  }

  @override
  String get hoyQuitar => 'Remove';

  @override
  String hoyUltimaVez(String fecha, String series) {
    return 'Last time ($fecha): $series';
  }

  @override
  String hoySerieConPeso(String peso, int reps) {
    return '$peso × $reps';
  }

  @override
  String hoySerieSoloReps(int reps) {
    return '× $reps';
  }

  @override
  String get asistenciaTitulo => 'Attendance';

  @override
  String get asistenciaEntrenado => 'Done';

  @override
  String get asistenciaExtra => 'Extra';

  @override
  String get asistenciaFalta => 'Missed';

  @override
  String get asistenciaPendiente => 'Pending';

  @override
  String get asistenciaPrevisto => 'Planned';

  @override
  String asistenciaMesAdherencia(
    int porcentaje,
    int entrenados,
    int previstos,
  ) {
    return 'This month: $porcentaje% · $entrenados of $previstos days';
  }

  @override
  String get asistenciaMesSinPrevistos => 'This month: no planned days';

  @override
  String asistenciaFaltasExtras(int faltas, int extras) {
    String _temp0 = intl.Intl.pluralLogic(
      faltas,
      locale: localeName,
      other: '$faltas missed',
      one: '1 missed',
    );
    String _temp1 = intl.Intl.pluralLogic(
      extras,
      locale: localeName,
      other: '$extras extra',
      one: '1 extra',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String asistencia4Semanas(int porcentaje) {
    return 'Last 4 weeks: $porcentaje%';
  }

  @override
  String get asistencia4SemanasSinPrevistos => 'Last 4 weeks: no planned days';

  @override
  String asistenciaRacha(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n weeks',
      one: '1 week',
    );
    return 'Streak: $_temp0';
  }

  @override
  String get asistenciaSinRacha => 'No streak';

  @override
  String get asistenciaMesAnterior => 'Previous month';

  @override
  String get asistenciaMesSiguiente => 'Next month';

  @override
  String get asistenciaVacio =>
      'Your attendance will show here once you create a routine or log a workout.';

  @override
  String asistenciaDiaEstado(String dia, String estado) {
    return '$dia: $estado';
  }

  @override
  String pesoActual(String peso, String fecha) {
    return '$peso · $fecha';
  }

  @override
  String pesoCambio7(String cambio) {
    return '$cambio in 7 days';
  }

  @override
  String pesoCambio30(String cambio) {
    return '$cambio in 30 days';
  }

  @override
  String pesoDistanciaObjetivo(String distancia, String objetivo) {
    return '$distancia to goal ($objetivo)';
  }

  @override
  String get pesoObjetivoAlcanzado => 'Goal reached';

  @override
  String pesoObjetivoActual(String objetivo) {
    return 'Goal: $objetivo';
  }

  @override
  String get pesoPeriodo30 => '30 days';

  @override
  String get pesoPeriodo90 => '90 days';

  @override
  String get pesoPeriodoTodo => 'All';

  @override
  String get pesoGraficaSinDatos =>
      'Log at least 2 weights in this period to see the chart.';

  @override
  String get pesoAnadir => 'Add weight';

  @override
  String get pesoEditar => 'Edit weight';

  @override
  String get pesoCampoFecha => 'Date';

  @override
  String get pesoCampoPeso => 'Weight';

  @override
  String pesoErrorRango(String min, String max, String unidad) {
    return 'Between $min and $max $unidad';
  }

  @override
  String pesoSustituirPregunta(String fecha) {
    return 'There is already a weight for $fecha. Replace it?';
  }

  @override
  String get pesoSustituir => 'Replace';

  @override
  String pesoBorrarPregunta(String fecha) {
    return 'Delete the weight for $fecha?';
  }

  @override
  String get pesoBorrar => 'Delete';

  @override
  String get pesoObjetivo => 'Goal weight';

  @override
  String get pesoQuitarObjetivo => 'Remove goal';

  @override
  String get pesoVacio =>
      'You haven\'t logged your weight yet. Tap Add weight to start.';

  @override
  String get cuerpoTitulo => 'Body';

  @override
  String get cuerpoPestanaPeso => 'Weight';

  @override
  String get cuerpoPestanaMedidas => 'Measurements';

  @override
  String get medidasAnadir => 'Add measurements';

  @override
  String get medidasVacio =>
      'You haven\'t logged any measurements yet. Tap Add measurements to start.';

  @override
  String get zonaCuello => 'Neck';

  @override
  String get zonaHombros => 'Shoulders';

  @override
  String get zonaPecho => 'Chest';

  @override
  String get zonaCintura => 'Waist';

  @override
  String get zonaCadera => 'Hips';

  @override
  String get zonaBrazoIzquierdo => 'Left arm';

  @override
  String get zonaBrazoDerecho => 'Right arm';

  @override
  String get zonaAntebrazo => 'Forearm';

  @override
  String get zonaMusloIzquierdo => 'Left thigh';

  @override
  String get zonaMusloDerecho => 'Right thigh';

  @override
  String get zonaGemelo => 'Calf';

  @override
  String medidasUltima(String medida, String fecha) {
    return '$medida · $fecha';
  }

  @override
  String medidasDesdePrimera(String cambio, String fecha) {
    return '$cambio since $fecha';
  }

  @override
  String medidasErrorRango(String min, String max, String unidad) {
    return 'Between $min and $max $unidad';
  }

  @override
  String get medidasNingunaEscrita => 'Enter at least one measurement.';

  @override
  String medidasSustituirPregunta(String fecha, String zonas) {
    return 'There are already measurements for $fecha in: $zonas. Replace them?';
  }

  @override
  String get medidasGraficaSinDatos =>
      'Log at least 2 measurements in this period to see the chart.';

  @override
  String get medidasEditar => 'Edit measurement';

  @override
  String medidasBorrarPregunta(String zona, String fecha) {
    return 'Delete the $zona measurement for $fecha?';
  }

  @override
  String get progresoRecords => 'Records';

  @override
  String get progresoPesoMaximo => 'Heaviest weight';

  @override
  String get progresoMejor1Rm => 'Best estimated 1RM';

  @override
  String get progresoMayorVolumen => 'Highest volume';

  @override
  String get progresoMaxReps => 'Most reps';

  @override
  String get progresoRepsSesion => 'Most reps in a session';

  @override
  String progresoReps(int n) {
    return '$n reps';
  }

  @override
  String get progresoHistorial => 'History';

  @override
  String get progresoRecord => 'Record';

  @override
  String get progresoGraficaSinDatos =>
      'Train this exercise on at least 2 days in this period to see the chart.';

  @override
  String get progresoVacio =>
      'No completed sets for this exercise yet. Mark them as done in Today to see your progress.';

  @override
  String get hoyVerProgreso => 'View progress';
}
