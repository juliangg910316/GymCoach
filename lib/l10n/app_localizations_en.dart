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
}
