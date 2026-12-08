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

  /// No description provided for @navRutina.
  ///
  /// In es, this message translates to:
  /// **'Rutina'**
  String get navRutina;

  /// No description provided for @comunAceptar.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get comunAceptar;

  /// No description provided for @comunDescartarCambios.
  ///
  /// In es, this message translates to:
  /// **'¿Descartar los cambios?'**
  String get comunDescartarCambios;

  /// No description provided for @comunDescartar.
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get comunDescartar;

  /// No description provided for @rutinaSinRutina.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes rutina. Crea una para planificar tus entrenamientos.'**
  String get rutinaSinRutina;

  /// No description provided for @rutinaCrear.
  ///
  /// In es, this message translates to:
  /// **'Crear rutina'**
  String get rutinaCrear;

  /// No description provided for @rutinaMenuEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar rutina'**
  String get rutinaMenuEditar;

  /// No description provided for @rutinaMenuNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva rutina'**
  String get rutinaMenuNueva;

  /// No description provided for @rutinaMenuBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar rutina'**
  String get rutinaMenuBorrar;

  /// No description provided for @rutinaConfirmarNueva.
  ///
  /// In es, this message translates to:
  /// **'La rutina «{nombre}» se sustituirá. Tus entrenamientos registrados no se borran.'**
  String rutinaConfirmarNueva(String nombre);

  /// No description provided for @rutinaConfirmarBorrar.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar la rutina «{nombre}»? Tus entrenamientos registrados no se borran.'**
  String rutinaConfirmarBorrar(String nombre);

  /// No description provided for @rutinaCopiarSemana.
  ///
  /// In es, this message translates to:
  /// **'Copiar la semana anterior'**
  String get rutinaCopiarSemana;

  /// No description provided for @rutinaConfirmarCopia.
  ///
  /// In es, this message translates to:
  /// **'Se sustituirá lo que hay en la semana {n}.'**
  String rutinaConfirmarCopia(int n);

  /// No description provided for @rutinaErrorCopiar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo copiar la semana. Inténtalo de nuevo.'**
  String get rutinaErrorCopiar;

  /// No description provided for @rutinaTipoSemanal.
  ///
  /// In es, this message translates to:
  /// **'Semanal'**
  String get rutinaTipoSemanal;

  /// No description provided for @rutinaTipoMensual.
  ///
  /// In es, this message translates to:
  /// **'Mensual (4 semanas)'**
  String get rutinaTipoMensual;

  /// No description provided for @rutinaSemana.
  ///
  /// In es, this message translates to:
  /// **'Semana {n}'**
  String rutinaSemana(int n);

  /// No description provided for @rutinaHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get rutinaHoy;

  /// Fecha ya formateada según el idioma (p. ej. «lunes 8 de diciembre»).
  ///
  /// In es, this message translates to:
  /// **'Empieza el {fecha}'**
  String rutinaEmpieza(String fecha);

  /// No description provided for @rutinaDescanso.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get rutinaDescanso;

  /// No description provided for @rutinaNumEjercicios.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 ejercicio} other{{n} ejercicios}}'**
  String rutinaNumEjercicios(int n);

  /// No description provided for @diaLunes.
  ///
  /// In es, this message translates to:
  /// **'Lunes'**
  String get diaLunes;

  /// No description provided for @diaMartes.
  ///
  /// In es, this message translates to:
  /// **'Martes'**
  String get diaMartes;

  /// No description provided for @diaMiercoles.
  ///
  /// In es, this message translates to:
  /// **'Miércoles'**
  String get diaMiercoles;

  /// No description provided for @diaJueves.
  ///
  /// In es, this message translates to:
  /// **'Jueves'**
  String get diaJueves;

  /// No description provided for @diaViernes.
  ///
  /// In es, this message translates to:
  /// **'Viernes'**
  String get diaViernes;

  /// No description provided for @diaSabado.
  ///
  /// In es, this message translates to:
  /// **'Sábado'**
  String get diaSabado;

  /// No description provided for @diaDomingo.
  ///
  /// In es, this message translates to:
  /// **'Domingo'**
  String get diaDomingo;

  /// No description provided for @rutinaFormTituloNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva rutina'**
  String get rutinaFormTituloNueva;

  /// No description provided for @rutinaFormTituloEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar rutina'**
  String get rutinaFormTituloEditar;

  /// No description provided for @rutinaFormNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get rutinaFormNombre;

  /// No description provided for @rutinaFormTipo.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get rutinaFormTipo;

  /// No description provided for @rutinaFormFechaInicio.
  ///
  /// In es, this message translates to:
  /// **'Fecha de inicio'**
  String get rutinaFormFechaInicio;

  /// No description provided for @diaRutinaTitulo.
  ///
  /// In es, this message translates to:
  /// **'{dia} · Semana {n}'**
  String diaRutinaTitulo(String dia, int n);

  /// No description provided for @diaRutinaNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre del día (opcional)'**
  String get diaRutinaNombre;

  /// No description provided for @diaRutinaAnadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir ejercicio'**
  String get diaRutinaAnadir;

  /// No description provided for @diaRutinaSeries.
  ///
  /// In es, this message translates to:
  /// **'Series'**
  String get diaRutinaSeries;

  /// No description provided for @diaRutinaReps.
  ///
  /// In es, this message translates to:
  /// **'Repeticiones'**
  String get diaRutinaReps;

  /// No description provided for @diaRutinaPeso.
  ///
  /// In es, this message translates to:
  /// **'Peso objetivo'**
  String get diaRutinaPeso;

  /// No description provided for @diaRutinaResumen.
  ///
  /// In es, this message translates to:
  /// **'{series} × {reps}'**
  String diaRutinaResumen(int series, int reps);

  /// Peso ya formateado con su unidad.
  ///
  /// In es, this message translates to:
  /// **'{series} × {reps} · {peso}'**
  String diaRutinaResumenConPeso(int series, int reps, String peso);

  /// No description provided for @diaRutinaErrorSeries.
  ///
  /// In es, this message translates to:
  /// **'Entre 1 y 10'**
  String get diaRutinaErrorSeries;

  /// No description provided for @diaRutinaErrorReps.
  ///
  /// In es, this message translates to:
  /// **'Entre 1 y 100'**
  String get diaRutinaErrorReps;

  /// No description provided for @diaRutinaErrorPeso.
  ///
  /// In es, this message translates to:
  /// **'Peso no válido'**
  String get diaRutinaErrorPeso;

  /// No description provided for @diaRutinaQuitar.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get diaRutinaQuitar;

  /// No description provided for @selectorEjercicioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Elegir ejercicio'**
  String get selectorEjercicioTitulo;

  /// No description provided for @ajustesIdioma.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get ajustesIdioma;

  /// No description provided for @ajustesIdiomaSistema.
  ///
  /// In es, this message translates to:
  /// **'Idioma del sistema'**
  String get ajustesIdiomaSistema;

  /// Nombre del idioma en ese idioma: igual en los tres ARB (D-16).
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get idiomaEspanol;

  /// Nombre del idioma en ese idioma: igual en los tres ARB (D-16).
  ///
  /// In es, this message translates to:
  /// **'Português'**
  String get idiomaPortugues;

  /// Nombre del idioma en ese idioma: igual en los tres ARB (D-16).
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get idiomaIngles;

  /// No description provided for @navHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get navHoy;

  /// Fecha ya formateada según el idioma (p. ej. «jueves 22 de enero»).
  ///
  /// In es, this message translates to:
  /// **'Hoy · {fecha}'**
  String hoyCabeceraHoy(String fecha);

  /// No description provided for @hoyVolverHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get hoyVolverHoy;

  /// No description provided for @hoyDiaAnterior.
  ///
  /// In es, this message translates to:
  /// **'Día anterior'**
  String get hoyDiaAnterior;

  /// No description provided for @hoyDiaSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Día siguiente'**
  String get hoyDiaSiguiente;

  /// No description provided for @hoyNombreYSemana.
  ///
  /// In es, this message translates to:
  /// **'{nombre} · Semana {n}'**
  String hoyNombreYSemana(String nombre, int n);

  /// No description provided for @hoyEntrenado.
  ///
  /// In es, this message translates to:
  /// **'Entrenado'**
  String get hoyEntrenado;

  /// No description provided for @hoySinRutina.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes rutina. Añade ejercicios para registrar lo que entrenas.'**
  String get hoySinRutina;

  /// No description provided for @hoyDescanso.
  ///
  /// In es, this message translates to:
  /// **'Día de descanso. Si entrenas igualmente, añade un ejercicio.'**
  String get hoyDescanso;

  /// No description provided for @hoySinEjercicios.
  ///
  /// In es, this message translates to:
  /// **'No hay ejercicios en este entrenamiento.'**
  String get hoySinEjercicios;

  /// No description provided for @hoyColSerie.
  ///
  /// In es, this message translates to:
  /// **'Serie'**
  String get hoyColSerie;

  /// No description provided for @hoyColPeso.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get hoyColPeso;

  /// No description provided for @hoyColReps.
  ///
  /// In es, this message translates to:
  /// **'Reps'**
  String get hoyColReps;

  /// No description provided for @hoyAnadirSerie.
  ///
  /// In es, this message translates to:
  /// **'Añadir serie'**
  String get hoyAnadirSerie;

  /// Etiqueta de accesibilidad de la casilla de una serie.
  ///
  /// In es, this message translates to:
  /// **'Serie {n} hecha'**
  String hoySerieHecha(int n);

  /// No description provided for @hoyQuitarSerie.
  ///
  /// In es, this message translates to:
  /// **'Quitar serie {n}'**
  String hoyQuitarSerie(int n);

  /// No description provided for @hoyQuitarEjercicio.
  ///
  /// In es, this message translates to:
  /// **'Quitar ejercicio'**
  String get hoyQuitarEjercicio;

  /// No description provided for @hoyConfirmarQuitar.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar «{ejercicio}» y sus series hechas?'**
  String hoyConfirmarQuitar(String ejercicio);

  /// No description provided for @hoyQuitar.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get hoyQuitar;

  /// Fecha corta ya formateada y series ya formateadas (p. ej. «60 kg × 8 · 57,5 kg × 7»).
  ///
  /// In es, this message translates to:
  /// **'La última vez ({fecha}): {series}'**
  String hoyUltimaVez(String fecha, String series);

  /// Una serie hecha: peso ya formateado con su unidad y repeticiones.
  ///
  /// In es, this message translates to:
  /// **'{peso} × {reps}'**
  String hoySerieConPeso(String peso, int reps);

  /// Una serie hecha con peso 0 (peso corporal).
  ///
  /// In es, this message translates to:
  /// **'× {reps}'**
  String hoySerieSoloReps(int reps);

  /// No description provided for @asistenciaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Asistencia'**
  String get asistenciaTitulo;

  /// No description provided for @asistenciaEntrenado.
  ///
  /// In es, this message translates to:
  /// **'Entrenado'**
  String get asistenciaEntrenado;

  /// No description provided for @asistenciaExtra.
  ///
  /// In es, this message translates to:
  /// **'Extra'**
  String get asistenciaExtra;

  /// No description provided for @asistenciaFalta.
  ///
  /// In es, this message translates to:
  /// **'Falta'**
  String get asistenciaFalta;

  /// No description provided for @asistenciaPendiente.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get asistenciaPendiente;

  /// No description provided for @asistenciaPrevisto.
  ///
  /// In es, this message translates to:
  /// **'Previsto'**
  String get asistenciaPrevisto;

  /// No description provided for @asistenciaMesAdherencia.
  ///
  /// In es, this message translates to:
  /// **'Este mes: {porcentaje} % · {entrenados} de {previstos} días'**
  String asistenciaMesAdherencia(int porcentaje, int entrenados, int previstos);

  /// No description provided for @asistenciaMesSinPrevistos.
  ///
  /// In es, this message translates to:
  /// **'Este mes: sin días previstos'**
  String get asistenciaMesSinPrevistos;

  /// No description provided for @asistenciaFaltasExtras.
  ///
  /// In es, this message translates to:
  /// **'{faltas, plural, =1{1 falta} other{{faltas} faltas}} · {extras, plural, =1{1 extra} other{{extras} extra}}'**
  String asistenciaFaltasExtras(int faltas, int extras);

  /// No description provided for @asistencia4Semanas.
  ///
  /// In es, this message translates to:
  /// **'Últimas 4 semanas: {porcentaje} %'**
  String asistencia4Semanas(int porcentaje);

  /// No description provided for @asistencia4SemanasSinPrevistos.
  ///
  /// In es, this message translates to:
  /// **'Últimas 4 semanas: sin días previstos'**
  String get asistencia4SemanasSinPrevistos;

  /// No description provided for @asistenciaRacha.
  ///
  /// In es, this message translates to:
  /// **'Racha: {n, plural, =1{1 semana} other{{n} semanas}}'**
  String asistenciaRacha(int n);

  /// No description provided for @asistenciaSinRacha.
  ///
  /// In es, this message translates to:
  /// **'Sin racha'**
  String get asistenciaSinRacha;

  /// No description provided for @asistenciaMesAnterior.
  ///
  /// In es, this message translates to:
  /// **'Mes anterior'**
  String get asistenciaMesAnterior;

  /// No description provided for @asistenciaMesSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Mes siguiente'**
  String get asistenciaMesSiguiente;

  /// No description provided for @asistenciaVacio.
  ///
  /// In es, this message translates to:
  /// **'Aquí verás tu asistencia cuando crees una rutina o registres un entrenamiento.'**
  String get asistenciaVacio;

  /// Etiqueta de accesibilidad de un día del calendario: fecha ya formateada y nombre del estado.
  ///
  /// In es, this message translates to:
  /// **'{dia}: {estado}'**
  String asistenciaDiaEstado(String dia, String estado);

  /// Peso ya formateado con su unidad y fecha corta.
  ///
  /// In es, this message translates to:
  /// **'{peso} · {fecha}'**
  String pesoActual(String peso, String fecha);

  /// Cambio ya formateado con signo y unidad (p. ej. «−0,8 kg»).
  ///
  /// In es, this message translates to:
  /// **'{cambio} en 7 días'**
  String pesoCambio7(String cambio);

  /// No description provided for @pesoCambio30.
  ///
  /// In es, this message translates to:
  /// **'{cambio} en 30 días'**
  String pesoCambio30(String cambio);

  /// Distancia y objetivo ya formateados con su unidad.
  ///
  /// In es, this message translates to:
  /// **'A {distancia} del objetivo ({objetivo})'**
  String pesoDistanciaObjetivo(String distancia, String objetivo);

  /// No description provided for @pesoObjetivoAlcanzado.
  ///
  /// In es, this message translates to:
  /// **'Objetivo alcanzado'**
  String get pesoObjetivoAlcanzado;

  /// No description provided for @pesoObjetivoActual.
  ///
  /// In es, this message translates to:
  /// **'Objetivo: {objetivo}'**
  String pesoObjetivoActual(String objetivo);

  /// No description provided for @pesoPeriodo30.
  ///
  /// In es, this message translates to:
  /// **'30 días'**
  String get pesoPeriodo30;

  /// No description provided for @pesoPeriodo90.
  ///
  /// In es, this message translates to:
  /// **'90 días'**
  String get pesoPeriodo90;

  /// No description provided for @pesoPeriodoTodo.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get pesoPeriodoTodo;

  /// No description provided for @pesoGraficaSinDatos.
  ///
  /// In es, this message translates to:
  /// **'Registra al menos 2 pesos en este periodo para ver la gráfica.'**
  String get pesoGraficaSinDatos;

  /// No description provided for @pesoAnadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir peso'**
  String get pesoAnadir;

  /// No description provided for @pesoEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar peso'**
  String get pesoEditar;

  /// No description provided for @pesoCampoFecha.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get pesoCampoFecha;

  /// No description provided for @pesoCampoPeso.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get pesoCampoPeso;

  /// Límites ya formateados sin unidad (p. ej. «44,1») y el símbolo de la unidad.
  ///
  /// In es, this message translates to:
  /// **'Entre {min} y {max} {unidad}'**
  String pesoErrorRango(String min, String max, String unidad);

  /// No description provided for @pesoSustituirPregunta.
  ///
  /// In es, this message translates to:
  /// **'Ya hay un peso del {fecha}. ¿Sustituirlo?'**
  String pesoSustituirPregunta(String fecha);

  /// No description provided for @pesoSustituir.
  ///
  /// In es, this message translates to:
  /// **'Sustituir'**
  String get pesoSustituir;

  /// No description provided for @pesoBorrarPregunta.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar el peso del {fecha}?'**
  String pesoBorrarPregunta(String fecha);

  /// No description provided for @pesoBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get pesoBorrar;

  /// No description provided for @pesoObjetivo.
  ///
  /// In es, this message translates to:
  /// **'Peso objetivo'**
  String get pesoObjetivo;

  /// No description provided for @pesoQuitarObjetivo.
  ///
  /// In es, this message translates to:
  /// **'Quitar objetivo'**
  String get pesoQuitarObjetivo;

  /// No description provided for @pesoVacio.
  ///
  /// In es, this message translates to:
  /// **'Aún no has registrado tu peso. Toca Añadir peso para empezar.'**
  String get pesoVacio;

  /// No description provided for @cuerpoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo'**
  String get cuerpoTitulo;

  /// No description provided for @cuerpoPestanaPeso.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get cuerpoPestanaPeso;

  /// No description provided for @cuerpoPestanaMedidas.
  ///
  /// In es, this message translates to:
  /// **'Medidas'**
  String get cuerpoPestanaMedidas;

  /// No description provided for @medidasAnadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir medidas'**
  String get medidasAnadir;

  /// No description provided for @medidasVacio.
  ///
  /// In es, this message translates to:
  /// **'Aún no has registrado medidas. Toca Añadir medidas para empezar.'**
  String get medidasVacio;

  /// No description provided for @zonaCuello.
  ///
  /// In es, this message translates to:
  /// **'Cuello'**
  String get zonaCuello;

  /// No description provided for @zonaHombros.
  ///
  /// In es, this message translates to:
  /// **'Hombros'**
  String get zonaHombros;

  /// No description provided for @zonaPecho.
  ///
  /// In es, this message translates to:
  /// **'Pecho'**
  String get zonaPecho;

  /// No description provided for @zonaCintura.
  ///
  /// In es, this message translates to:
  /// **'Cintura'**
  String get zonaCintura;

  /// No description provided for @zonaCadera.
  ///
  /// In es, this message translates to:
  /// **'Cadera'**
  String get zonaCadera;

  /// No description provided for @zonaBrazoIzquierdo.
  ///
  /// In es, this message translates to:
  /// **'Brazo izquierdo'**
  String get zonaBrazoIzquierdo;

  /// No description provided for @zonaBrazoDerecho.
  ///
  /// In es, this message translates to:
  /// **'Brazo derecho'**
  String get zonaBrazoDerecho;

  /// No description provided for @zonaAntebrazo.
  ///
  /// In es, this message translates to:
  /// **'Antebrazo'**
  String get zonaAntebrazo;

  /// No description provided for @zonaMusloIzquierdo.
  ///
  /// In es, this message translates to:
  /// **'Muslo izquierdo'**
  String get zonaMusloIzquierdo;

  /// No description provided for @zonaMusloDerecho.
  ///
  /// In es, this message translates to:
  /// **'Muslo derecho'**
  String get zonaMusloDerecho;

  /// No description provided for @zonaGemelo.
  ///
  /// In es, this message translates to:
  /// **'Gemelo'**
  String get zonaGemelo;

  /// Última medida ya formateada con su unidad y fecha corta.
  ///
  /// In es, this message translates to:
  /// **'{medida} · {fecha}'**
  String medidasUltima(String medida, String fecha);

  /// Cambio con signo y unidad desde la primera medida, y su fecha corta.
  ///
  /// In es, this message translates to:
  /// **'{cambio} desde {fecha}'**
  String medidasDesdePrimera(String cambio, String fecha);

  /// Límites de una medida ya formateados y símbolo de la unidad.
  ///
  /// In es, this message translates to:
  /// **'Entre {min} y {max} {unidad}'**
  String medidasErrorRango(String min, String max, String unidad);

  /// No description provided for @medidasNingunaEscrita.
  ///
  /// In es, this message translates to:
  /// **'Escribe al menos una medida.'**
  String get medidasNingunaEscrita;

  /// Fecha corta y nombres de las zonas que ya tienen medida, separados por comas.
  ///
  /// In es, this message translates to:
  /// **'Ya hay medidas del {fecha} en: {zonas}. ¿Sustituirlas?'**
  String medidasSustituirPregunta(String fecha, String zonas);

  /// No description provided for @medidasGraficaSinDatos.
  ///
  /// In es, this message translates to:
  /// **'Registra al menos 2 medidas en este periodo para ver la gráfica.'**
  String get medidasGraficaSinDatos;

  /// No description provided for @medidasEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar medida'**
  String get medidasEditar;

  /// Nombre de la zona y fecha corta de la medida.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar la medida de {zona} del {fecha}?'**
  String medidasBorrarPregunta(String zona, String fecha);

  /// No description provided for @progresoRecords.
  ///
  /// In es, this message translates to:
  /// **'Récords'**
  String get progresoRecords;

  /// No description provided for @progresoPesoMaximo.
  ///
  /// In es, this message translates to:
  /// **'Peso máximo'**
  String get progresoPesoMaximo;

  /// No description provided for @progresoMejor1Rm.
  ///
  /// In es, this message translates to:
  /// **'Mejor 1RM estimado'**
  String get progresoMejor1Rm;

  /// No description provided for @progresoMayorVolumen.
  ///
  /// In es, this message translates to:
  /// **'Mayor volumen'**
  String get progresoMayorVolumen;

  /// No description provided for @progresoMaxReps.
  ///
  /// In es, this message translates to:
  /// **'Máximo de repeticiones'**
  String get progresoMaxReps;

  /// No description provided for @progresoRepsSesion.
  ///
  /// In es, this message translates to:
  /// **'Más repeticiones en una sesión'**
  String get progresoRepsSesion;

  /// Repeticiones de un récord de peso corporal.
  ///
  /// In es, this message translates to:
  /// **'{n} reps'**
  String progresoReps(int n);

  /// No description provided for @progresoHistorial.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get progresoHistorial;

  /// Distintivo de la serie que tiene un récord vigente (tooltip y semántica del icono en Hoy).
  ///
  /// In es, this message translates to:
  /// **'Récord'**
  String get progresoRecord;

  /// No description provided for @progresoGraficaSinDatos.
  ///
  /// In es, this message translates to:
  /// **'Entrena este ejercicio al menos 2 días en este periodo para ver la gráfica.'**
  String get progresoGraficaSinDatos;

  /// No description provided for @progresoVacio.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay series hechas de este ejercicio. Márcalas como hechas en Hoy para ver tu progreso.'**
  String get progresoVacio;

  /// No description provided for @hoyVerProgreso.
  ///
  /// In es, this message translates to:
  /// **'Ver progreso'**
  String get hoyVerProgreso;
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
