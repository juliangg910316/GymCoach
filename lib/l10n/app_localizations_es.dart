// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'GymCoach';

  @override
  String get navEjercicios => 'Ejercicios';

  @override
  String get navAjustes => 'Ajustes';

  @override
  String get comunGuardar => 'Guardar';

  @override
  String get comunBorrar => 'Borrar';

  @override
  String get comunCancelar => 'Cancelar';

  @override
  String get comunErrorGuardar => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get comunErrorBorrar => 'No se pudo borrar. Inténtalo de nuevo.';

  @override
  String get comunErrorCargar => 'No se pudieron cargar los datos.';

  @override
  String get comunReintentar => 'Reintentar';

  @override
  String get ejerciciosBuscar => 'Buscar ejercicio';

  @override
  String get ejerciciosFiltroTodos => 'Todos';

  @override
  String get ejerciciosEtiquetaPropio => 'Propio';

  @override
  String get ejerciciosAnadir => 'Añadir ejercicio';

  @override
  String get ejerciciosSinResultados =>
      'No hay ejercicios que coincidan. Cambia la búsqueda o añade uno propio.';

  @override
  String get ejercicioFormTituloNuevo => 'Nuevo ejercicio';

  @override
  String get ejercicioFormTituloEditar => 'Editar ejercicio';

  @override
  String get ejercicioFormNombre => 'Nombre';

  @override
  String get ejercicioFormGrupo => 'Grupo muscular';

  @override
  String get ejercicioFormErrorNombreVacio => 'Escribe un nombre';

  @override
  String get ejercicioFormErrorNombreLargo => 'Máximo 40 caracteres';

  @override
  String get ejercicioFormErrorNombreRepetido =>
      'Ya existe un ejercicio con ese nombre';

  @override
  String get ejercicioFormErrorGrupo => 'Elige un grupo muscular';

  @override
  String ejercicioBorrarTitulo(String nombre) {
    return '¿Borrar «$nombre»?';
  }

  @override
  String get ejercicioBorrarAvisoEnUso =>
      'Se usa en tu rutina o historial: dejará de aparecer en el catálogo, pero se conservará en el historial.';

  @override
  String get ajustesUnidadPeso => 'Peso';

  @override
  String get ajustesUnidadMedida => 'Medidas';

  @override
  String get unidadKg => 'kg';

  @override
  String get unidadLb => 'lb';

  @override
  String get unidadCm => 'cm';

  @override
  String get unidadIn => 'in';

  @override
  String get grupoPecho => 'Pecho';

  @override
  String get grupoEspalda => 'Espalda';

  @override
  String get grupoHombros => 'Hombros';

  @override
  String get grupoBiceps => 'Bíceps';

  @override
  String get grupoTriceps => 'Tríceps';

  @override
  String get grupoPiernas => 'Piernas';

  @override
  String get grupoGluteos => 'Glúteos';

  @override
  String get grupoAbdomen => 'Abdomen';

  @override
  String get ejercicioPressBanca => 'Press de banca';

  @override
  String get ejercicioPressInclinadoMancuernas =>
      'Press inclinado con mancuernas';

  @override
  String get ejercicioAperturasMancuernas => 'Aperturas con mancuernas';

  @override
  String get ejercicioFondosParalelas => 'Fondos en paralelas';

  @override
  String get ejercicioFlexiones => 'Flexiones';

  @override
  String get ejercicioDominadas => 'Dominadas';

  @override
  String get ejercicioJalonPecho => 'Jalón al pecho';

  @override
  String get ejercicioRemoBarra => 'Remo con barra';

  @override
  String get ejercicioRemoMancuerna => 'Remo con mancuerna';

  @override
  String get ejercicioRemoPoleaBaja => 'Remo en polea baja';

  @override
  String get ejercicioPressMilitar => 'Press militar';

  @override
  String get ejercicioElevacionesLaterales => 'Elevaciones laterales';

  @override
  String get ejercicioElevacionesFrontales => 'Elevaciones frontales';

  @override
  String get ejercicioPajaros => 'Pájaros';

  @override
  String get ejercicioCurlBarra => 'Curl con barra';

  @override
  String get ejercicioCurlMancuernas => 'Curl con mancuernas';

  @override
  String get ejercicioCurlMartillo => 'Curl martillo';

  @override
  String get ejercicioExtensionTricepsPolea => 'Extensión de tríceps en polea';

  @override
  String get ejercicioPressFrances => 'Press francés';

  @override
  String get ejercicioExtensionTricepsSobreCabeza =>
      'Extensión de tríceps sobre la cabeza';

  @override
  String get ejercicioSentadilla => 'Sentadilla';

  @override
  String get ejercicioPrensaPiernas => 'Prensa de piernas';

  @override
  String get ejercicioPesoMuerto => 'Peso muerto';

  @override
  String get ejercicioExtensionCuadriceps => 'Extensión de cuádriceps';

  @override
  String get ejercicioCurlFemoral => 'Curl femoral';

  @override
  String get ejercicioZancadas => 'Zancadas';

  @override
  String get ejercicioElevacionTalones => 'Elevación de talones de pie';

  @override
  String get ejercicioHipThrust => 'Hip thrust';

  @override
  String get ejercicioPesoMuertoRumano => 'Peso muerto rumano';

  @override
  String get ejercicioPatadaGluteoPolea => 'Patada de glúteo en polea';

  @override
  String get ejercicioAbduccionCadera => 'Abducción de cadera en máquina';

  @override
  String get ejercicioPlancha => 'Plancha';

  @override
  String get ejercicioCrunch => 'Crunch abdominal';

  @override
  String get ejercicioElevacionPiernasColgado => 'Elevación de piernas colgado';

  @override
  String get ejercicioRuedaAbdominal => 'Rueda abdominal';
}
