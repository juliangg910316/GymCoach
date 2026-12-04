import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'GymCoach'**
  String get appTitle;

  /// No description provided for @navEjercicios.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios'**
  String get navEjercicios;

  /// No description provided for @navAjustes.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get navAjustes;

  /// No description provided for @comunGuardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get comunGuardar;

  /// No description provided for @comunBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get comunBorrar;

  /// No description provided for @comunCancelar.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get comunCancelar;

  /// No description provided for @comunErrorGuardar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar. Inténtalo de nuevo.'**
  String get comunErrorGuardar;

  /// No description provided for @comunErrorBorrar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo borrar. Inténtalo de nuevo.'**
  String get comunErrorBorrar;

  /// No description provided for @comunErrorCargar.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar los datos.'**
  String get comunErrorCargar;

  /// No description provided for @comunReintentar.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get comunReintentar;

  /// No description provided for @ejerciciosBuscar.
  ///
  /// In es, this message translates to:
  /// **'Buscar ejercicio'**
  String get ejerciciosBuscar;

  /// No description provided for @ejerciciosFiltroTodos.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get ejerciciosFiltroTodos;

  /// No description provided for @ejerciciosEtiquetaPropio.
  ///
  /// In es, this message translates to:
  /// **'Propio'**
  String get ejerciciosEtiquetaPropio;

  /// No description provided for @ejerciciosAnadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir ejercicio'**
  String get ejerciciosAnadir;

  /// No description provided for @ejerciciosSinResultados.
  ///
  /// In es, this message translates to:
  /// **'No hay ejercicios que coincidan. Cambia la búsqueda o añade uno propio.'**
  String get ejerciciosSinResultados;

  /// No description provided for @ejercicioFormTituloNuevo.
  ///
  /// In es, this message translates to:
  /// **'Nuevo ejercicio'**
  String get ejercicioFormTituloNuevo;

  /// No description provided for @ejercicioFormTituloEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar ejercicio'**
  String get ejercicioFormTituloEditar;

  /// No description provided for @ejercicioFormNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get ejercicioFormNombre;

  /// No description provided for @ejercicioFormGrupo.
  ///
  /// In es, this message translates to:
  /// **'Grupo muscular'**
  String get ejercicioFormGrupo;

  /// No description provided for @ejercicioFormErrorNombreVacio.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre'**
  String get ejercicioFormErrorNombreVacio;

  /// No description provided for @ejercicioFormErrorNombreLargo.
  ///
  /// In es, this message translates to:
  /// **'Máximo 40 caracteres'**
  String get ejercicioFormErrorNombreLargo;

  /// No description provided for @ejercicioFormErrorNombreRepetido.
  ///
  /// In es, this message translates to:
  /// **'Ya existe un ejercicio con ese nombre'**
  String get ejercicioFormErrorNombreRepetido;

  /// No description provided for @ejercicioFormErrorGrupo.
  ///
  /// In es, this message translates to:
  /// **'Elige un grupo muscular'**
  String get ejercicioFormErrorGrupo;

  /// Título del diálogo para confirmar el borrado de un ejercicio propio.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar «{nombre}»?'**
  String ejercicioBorrarTitulo(String nombre);

  /// No description provided for @ejercicioBorrarAvisoEnUso.
  ///
  /// In es, this message translates to:
  /// **'Se usa en tu rutina o historial: dejará de aparecer en el catálogo, pero se conservará en el historial.'**
  String get ejercicioBorrarAvisoEnUso;

  /// No description provided for @ajustesUnidadPeso.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get ajustesUnidadPeso;

  /// No description provided for @ajustesUnidadMedida.
  ///
  /// In es, this message translates to:
  /// **'Medidas'**
  String get ajustesUnidadMedida;

  /// No description provided for @unidadKg.
  ///
  /// In es, this message translates to:
  /// **'kg'**
  String get unidadKg;

  /// No description provided for @unidadLb.
  ///
  /// In es, this message translates to:
  /// **'lb'**
  String get unidadLb;

  /// No description provided for @unidadCm.
  ///
  /// In es, this message translates to:
  /// **'cm'**
  String get unidadCm;

  /// No description provided for @unidadIn.
  ///
  /// In es, this message translates to:
  /// **'in'**
  String get unidadIn;

  /// No description provided for @grupoPecho.
  ///
  /// In es, this message translates to:
  /// **'Pecho'**
  String get grupoPecho;

  /// No description provided for @grupoEspalda.
  ///
  /// In es, this message translates to:
  /// **'Espalda'**
  String get grupoEspalda;

  /// No description provided for @grupoHombros.
  ///
  /// In es, this message translates to:
  /// **'Hombros'**
  String get grupoHombros;

  /// No description provided for @grupoBiceps.
  ///
  /// In es, this message translates to:
  /// **'Bíceps'**
  String get grupoBiceps;

  /// No description provided for @grupoTriceps.
  ///
  /// In es, this message translates to:
  /// **'Tríceps'**
  String get grupoTriceps;

  /// No description provided for @grupoPiernas.
  ///
  /// In es, this message translates to:
  /// **'Piernas'**
  String get grupoPiernas;

  /// No description provided for @grupoGluteos.
  ///
  /// In es, this message translates to:
  /// **'Glúteos'**
  String get grupoGluteos;

  /// No description provided for @grupoAbdomen.
  ///
  /// In es, this message translates to:
  /// **'Abdomen'**
  String get grupoAbdomen;

  /// No description provided for @ejercicioPressBanca.
  ///
  /// In es, this message translates to:
  /// **'Press de banca'**
  String get ejercicioPressBanca;

  /// No description provided for @ejercicioPressInclinadoMancuernas.
  ///
  /// In es, this message translates to:
  /// **'Press inclinado con mancuernas'**
  String get ejercicioPressInclinadoMancuernas;

  /// No description provided for @ejercicioAperturasMancuernas.
  ///
  /// In es, this message translates to:
  /// **'Aperturas con mancuernas'**
  String get ejercicioAperturasMancuernas;

  /// No description provided for @ejercicioFondosParalelas.
  ///
  /// In es, this message translates to:
  /// **'Fondos en paralelas'**
  String get ejercicioFondosParalelas;

  /// No description provided for @ejercicioFlexiones.
  ///
  /// In es, this message translates to:
  /// **'Flexiones'**
  String get ejercicioFlexiones;

  /// No description provided for @ejercicioDominadas.
  ///
  /// In es, this message translates to:
  /// **'Dominadas'**
  String get ejercicioDominadas;

  /// No description provided for @ejercicioJalonPecho.
  ///
  /// In es, this message translates to:
  /// **'Jalón al pecho'**
  String get ejercicioJalonPecho;

  /// No description provided for @ejercicioRemoBarra.
  ///
  /// In es, this message translates to:
  /// **'Remo con barra'**
  String get ejercicioRemoBarra;

  /// No description provided for @ejercicioRemoMancuerna.
  ///
  /// In es, this message translates to:
  /// **'Remo con mancuerna'**
  String get ejercicioRemoMancuerna;

  /// No description provided for @ejercicioRemoPoleaBaja.
  ///
  /// In es, this message translates to:
  /// **'Remo en polea baja'**
  String get ejercicioRemoPoleaBaja;

  /// No description provided for @ejercicioPressMilitar.
  ///
  /// In es, this message translates to:
  /// **'Press militar'**
  String get ejercicioPressMilitar;

  /// No description provided for @ejercicioElevacionesLaterales.
  ///
  /// In es, this message translates to:
  /// **'Elevaciones laterales'**
  String get ejercicioElevacionesLaterales;

  /// No description provided for @ejercicioElevacionesFrontales.
  ///
  /// In es, this message translates to:
  /// **'Elevaciones frontales'**
  String get ejercicioElevacionesFrontales;

  /// No description provided for @ejercicioPajaros.
  ///
  /// In es, this message translates to:
  /// **'Pájaros'**
  String get ejercicioPajaros;

  /// No description provided for @ejercicioCurlBarra.
  ///
  /// In es, this message translates to:
  /// **'Curl con barra'**
  String get ejercicioCurlBarra;

  /// No description provided for @ejercicioCurlMancuernas.
  ///
  /// In es, this message translates to:
  /// **'Curl con mancuernas'**
  String get ejercicioCurlMancuernas;

  /// No description provided for @ejercicioCurlMartillo.
  ///
  /// In es, this message translates to:
  /// **'Curl martillo'**
  String get ejercicioCurlMartillo;

  /// No description provided for @ejercicioExtensionTricepsPolea.
  ///
  /// In es, this message translates to:
  /// **'Extensión de tríceps en polea'**
  String get ejercicioExtensionTricepsPolea;

  /// No description provided for @ejercicioPressFrances.
  ///
  /// In es, this message translates to:
  /// **'Press francés'**
  String get ejercicioPressFrances;

  /// No description provided for @ejercicioExtensionTricepsSobreCabeza.
  ///
  /// In es, this message translates to:
  /// **'Extensión de tríceps sobre la cabeza'**
  String get ejercicioExtensionTricepsSobreCabeza;

  /// No description provided for @ejercicioSentadilla.
  ///
  /// In es, this message translates to:
  /// **'Sentadilla'**
  String get ejercicioSentadilla;

  /// No description provided for @ejercicioPrensaPiernas.
  ///
  /// In es, this message translates to:
  /// **'Prensa de piernas'**
  String get ejercicioPrensaPiernas;

  /// No description provided for @ejercicioPesoMuerto.
  ///
  /// In es, this message translates to:
  /// **'Peso muerto'**
  String get ejercicioPesoMuerto;

  /// No description provided for @ejercicioExtensionCuadriceps.
  ///
  /// In es, this message translates to:
  /// **'Extensión de cuádriceps'**
  String get ejercicioExtensionCuadriceps;

  /// No description provided for @ejercicioCurlFemoral.
  ///
  /// In es, this message translates to:
  /// **'Curl femoral'**
  String get ejercicioCurlFemoral;

  /// No description provided for @ejercicioZancadas.
  ///
  /// In es, this message translates to:
  /// **'Zancadas'**
  String get ejercicioZancadas;

  /// No description provided for @ejercicioElevacionTalones.
  ///
  /// In es, this message translates to:
  /// **'Elevación de talones de pie'**
  String get ejercicioElevacionTalones;

  /// No description provided for @ejercicioHipThrust.
  ///
  /// In es, this message translates to:
  /// **'Hip thrust'**
  String get ejercicioHipThrust;

  /// No description provided for @ejercicioPesoMuertoRumano.
  ///
  /// In es, this message translates to:
  /// **'Peso muerto rumano'**
  String get ejercicioPesoMuertoRumano;

  /// No description provided for @ejercicioPatadaGluteoPolea.
  ///
  /// In es, this message translates to:
  /// **'Patada de glúteo en polea'**
  String get ejercicioPatadaGluteoPolea;

  /// No description provided for @ejercicioAbduccionCadera.
  ///
  /// In es, this message translates to:
  /// **'Abducción de cadera en máquina'**
  String get ejercicioAbduccionCadera;

  /// No description provided for @ejercicioPlancha.
  ///
  /// In es, this message translates to:
  /// **'Plancha'**
  String get ejercicioPlancha;

  /// No description provided for @ejercicioCrunch.
  ///
  /// In es, this message translates to:
  /// **'Crunch abdominal'**
  String get ejercicioCrunch;

  /// No description provided for @ejercicioElevacionPiernasColgado.
  ///
  /// In es, this message translates to:
  /// **'Elevación de piernas colgado'**
  String get ejercicioElevacionPiernasColgado;

  /// No description provided for @ejercicioRuedaAbdominal.
  ///
  /// In es, this message translates to:
  /// **'Rueda abdominal'**
  String get ejercicioRuedaAbdominal;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
