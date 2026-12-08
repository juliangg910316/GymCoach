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

  @override
  String get navRutina => 'Rutina';

  @override
  String get comunAceptar => 'Aceptar';

  @override
  String get comunDescartarCambios => '¿Descartar los cambios?';

  @override
  String get comunDescartar => 'Descartar';

  @override
  String get rutinaSinRutina =>
      'Aún no tienes rutina. Crea una para planificar tus entrenamientos.';

  @override
  String get rutinaCrear => 'Crear rutina';

  @override
  String get rutinaMenuEditar => 'Editar rutina';

  @override
  String get rutinaMenuNueva => 'Nueva rutina';

  @override
  String get rutinaMenuBorrar => 'Borrar rutina';

  @override
  String rutinaConfirmarNueva(String nombre) {
    return 'La rutina «$nombre» se sustituirá. Tus entrenamientos registrados no se borran.';
  }

  @override
  String rutinaConfirmarBorrar(String nombre) {
    return '¿Borrar la rutina «$nombre»? Tus entrenamientos registrados no se borran.';
  }

  @override
  String get rutinaCopiarSemana => 'Copiar la semana anterior';

  @override
  String rutinaConfirmarCopia(int n) {
    return 'Se sustituirá lo que hay en la semana $n.';
  }

  @override
  String get rutinaErrorCopiar =>
      'No se pudo copiar la semana. Inténtalo de nuevo.';

  @override
  String get rutinaTipoSemanal => 'Semanal';

  @override
  String get rutinaTipoMensual => 'Mensual (4 semanas)';

  @override
  String rutinaSemana(int n) {
    return 'Semana $n';
  }

  @override
  String get rutinaHoy => 'Hoy';

  @override
  String rutinaEmpieza(String fecha) {
    return 'Empieza el $fecha';
  }

  @override
  String get rutinaDescanso => 'Descanso';

  @override
  String rutinaNumEjercicios(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ejercicios',
      one: '1 ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get diaLunes => 'Lunes';

  @override
  String get diaMartes => 'Martes';

  @override
  String get diaMiercoles => 'Miércoles';

  @override
  String get diaJueves => 'Jueves';

  @override
  String get diaViernes => 'Viernes';

  @override
  String get diaSabado => 'Sábado';

  @override
  String get diaDomingo => 'Domingo';

  @override
  String get rutinaFormTituloNueva => 'Nueva rutina';

  @override
  String get rutinaFormTituloEditar => 'Editar rutina';

  @override
  String get rutinaFormNombre => 'Nombre';

  @override
  String get rutinaFormTipo => 'Tipo';

  @override
  String get rutinaFormFechaInicio => 'Fecha de inicio';

  @override
  String diaRutinaTitulo(String dia, int n) {
    return '$dia · Semana $n';
  }

  @override
  String get diaRutinaNombre => 'Nombre del día (opcional)';

  @override
  String get diaRutinaAnadir => 'Añadir ejercicio';

  @override
  String get diaRutinaSeries => 'Series';

  @override
  String get diaRutinaReps => 'Repeticiones';

  @override
  String get diaRutinaPeso => 'Peso objetivo';

  @override
  String diaRutinaResumen(int series, int reps) {
    return '$series × $reps';
  }

  @override
  String diaRutinaResumenConPeso(int series, int reps, String peso) {
    return '$series × $reps · $peso';
  }

  @override
  String get diaRutinaErrorSeries => 'Entre 1 y 10';

  @override
  String get diaRutinaErrorReps => 'Entre 1 y 100';

  @override
  String get diaRutinaErrorPeso => 'Peso no válido';

  @override
  String get diaRutinaQuitar => 'Quitar';

  @override
  String get selectorEjercicioTitulo => 'Elegir ejercicio';

  @override
  String get ajustesIdioma => 'Idioma';

  @override
  String get ajustesIdiomaSistema => 'Idioma del sistema';

  @override
  String get idiomaEspanol => 'Español';

  @override
  String get idiomaPortugues => 'Português';

  @override
  String get idiomaIngles => 'English';

  @override
  String get navHoy => 'Hoy';

  @override
  String hoyCabeceraHoy(String fecha) {
    return 'Hoy · $fecha';
  }

  @override
  String get hoyVolverHoy => 'Hoy';

  @override
  String get hoyDiaAnterior => 'Día anterior';

  @override
  String get hoyDiaSiguiente => 'Día siguiente';

  @override
  String hoyNombreYSemana(String nombre, int n) {
    return '$nombre · Semana $n';
  }

  @override
  String get hoyEntrenado => 'Entrenado';

  @override
  String get hoySinRutina =>
      'Aún no tienes rutina. Añade ejercicios para registrar lo que entrenas.';

  @override
  String get hoyDescanso =>
      'Día de descanso. Si entrenas igualmente, añade un ejercicio.';

  @override
  String get hoySinEjercicios => 'No hay ejercicios en este entrenamiento.';

  @override
  String get hoyColSerie => 'Serie';

  @override
  String get hoyColPeso => 'Peso';

  @override
  String get hoyColReps => 'Reps';

  @override
  String get hoyAnadirSerie => 'Añadir serie';

  @override
  String hoySerieHecha(int n) {
    return 'Serie $n hecha';
  }

  @override
  String hoyQuitarSerie(int n) {
    return 'Quitar serie $n';
  }

  @override
  String get hoyQuitarEjercicio => 'Quitar ejercicio';

  @override
  String hoyConfirmarQuitar(String ejercicio) {
    return '¿Quitar «$ejercicio» y sus series hechas?';
  }

  @override
  String get hoyQuitar => 'Quitar';

  @override
  String hoyUltimaVez(String fecha, String series) {
    return 'La última vez ($fecha): $series';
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
  String get asistenciaTitulo => 'Asistencia';

  @override
  String get asistenciaEntrenado => 'Entrenado';

  @override
  String get asistenciaExtra => 'Extra';

  @override
  String get asistenciaFalta => 'Falta';

  @override
  String get asistenciaPendiente => 'Pendiente';

  @override
  String get asistenciaPrevisto => 'Previsto';

  @override
  String asistenciaMesAdherencia(
    int porcentaje,
    int entrenados,
    int previstos,
  ) {
    return 'Este mes: $porcentaje % · $entrenados de $previstos días';
  }

  @override
  String get asistenciaMesSinPrevistos => 'Este mes: sin días previstos';

  @override
  String asistenciaFaltasExtras(int faltas, int extras) {
    String _temp0 = intl.Intl.pluralLogic(
      faltas,
      locale: localeName,
      other: '$faltas faltas',
      one: '1 falta',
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
    return 'Últimas 4 semanas: $porcentaje %';
  }

  @override
  String get asistencia4SemanasSinPrevistos =>
      'Últimas 4 semanas: sin días previstos';

  @override
  String asistenciaRacha(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n semanas',
      one: '1 semana',
    );
    return 'Racha: $_temp0';
  }

  @override
  String get asistenciaSinRacha => 'Sin racha';

  @override
  String get asistenciaMesAnterior => 'Mes anterior';

  @override
  String get asistenciaMesSiguiente => 'Mes siguiente';

  @override
  String get asistenciaVacio =>
      'Aquí verás tu asistencia cuando crees una rutina o registres un entrenamiento.';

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
    return '$cambio en 7 días';
  }

  @override
  String pesoCambio30(String cambio) {
    return '$cambio en 30 días';
  }

  @override
  String pesoDistanciaObjetivo(String distancia, String objetivo) {
    return 'A $distancia del objetivo ($objetivo)';
  }

  @override
  String get pesoObjetivoAlcanzado => 'Objetivo alcanzado';

  @override
  String pesoObjetivoActual(String objetivo) {
    return 'Objetivo: $objetivo';
  }

  @override
  String get pesoPeriodo30 => '30 días';

  @override
  String get pesoPeriodo90 => '90 días';

  @override
  String get pesoPeriodoTodo => 'Todo';

  @override
  String get pesoGraficaSinDatos =>
      'Registra al menos 2 pesos en este periodo para ver la gráfica.';

  @override
  String get pesoAnadir => 'Añadir peso';

  @override
  String get pesoEditar => 'Editar peso';

  @override
  String get pesoCampoFecha => 'Fecha';

  @override
  String get pesoCampoPeso => 'Peso';

  @override
  String pesoErrorRango(String min, String max, String unidad) {
    return 'Entre $min y $max $unidad';
  }

  @override
  String pesoSustituirPregunta(String fecha) {
    return 'Ya hay un peso del $fecha. ¿Sustituirlo?';
  }

  @override
  String get pesoSustituir => 'Sustituir';

  @override
  String pesoBorrarPregunta(String fecha) {
    return '¿Borrar el peso del $fecha?';
  }

  @override
  String get pesoBorrar => 'Borrar';

  @override
  String get pesoObjetivo => 'Peso objetivo';

  @override
  String get pesoQuitarObjetivo => 'Quitar objetivo';

  @override
  String get pesoVacio =>
      'Aún no has registrado tu peso. Toca Añadir peso para empezar.';

  @override
  String get cuerpoTitulo => 'Cuerpo';

  @override
  String get cuerpoPestanaPeso => 'Peso';

  @override
  String get cuerpoPestanaMedidas => 'Medidas';

  @override
  String get medidasAnadir => 'Añadir medidas';

  @override
  String get medidasVacio =>
      'Aún no has registrado medidas. Toca Añadir medidas para empezar.';

  @override
  String get zonaCuello => 'Cuello';

  @override
  String get zonaHombros => 'Hombros';

  @override
  String get zonaPecho => 'Pecho';

  @override
  String get zonaCintura => 'Cintura';

  @override
  String get zonaCadera => 'Cadera';

  @override
  String get zonaBrazoIzquierdo => 'Brazo izquierdo';

  @override
  String get zonaBrazoDerecho => 'Brazo derecho';

  @override
  String get zonaAntebrazo => 'Antebrazo';

  @override
  String get zonaMusloIzquierdo => 'Muslo izquierdo';

  @override
  String get zonaMusloDerecho => 'Muslo derecho';

  @override
  String get zonaGemelo => 'Gemelo';

  @override
  String medidasUltima(String medida, String fecha) {
    return '$medida · $fecha';
  }

  @override
  String medidasDesdePrimera(String cambio, String fecha) {
    return '$cambio desde $fecha';
  }

  @override
  String medidasErrorRango(String min, String max, String unidad) {
    return 'Entre $min y $max $unidad';
  }

  @override
  String get medidasNingunaEscrita => 'Escribe al menos una medida.';

  @override
  String medidasSustituirPregunta(String fecha, String zonas) {
    return 'Ya hay medidas del $fecha en: $zonas. ¿Sustituirlas?';
  }

  @override
  String get medidasGraficaSinDatos =>
      'Registra al menos 2 medidas en este periodo para ver la gráfica.';

  @override
  String get medidasEditar => 'Editar medida';

  @override
  String medidasBorrarPregunta(String zona, String fecha) {
    return '¿Borrar la medida de $zona del $fecha?';
  }

  @override
  String get progresoRecords => 'Récords';

  @override
  String get progresoPesoMaximo => 'Peso máximo';

  @override
  String get progresoMejor1Rm => 'Mejor 1RM estimado';

  @override
  String get progresoMayorVolumen => 'Mayor volumen';

  @override
  String get progresoMaxReps => 'Máximo de repeticiones';

  @override
  String get progresoRepsSesion => 'Más repeticiones en una sesión';

  @override
  String progresoReps(int n) {
    return '$n reps';
  }

  @override
  String get progresoHistorial => 'Historial';

  @override
  String get progresoRecord => 'Récord';

  @override
  String get progresoGraficaSinDatos =>
      'Entrena este ejercicio al menos 2 días en este periodo para ver la gráfica.';

  @override
  String get progresoVacio =>
      'Aún no hay series hechas de este ejercicio. Márcalas como hechas en Hoy para ver tu progreso.';

  @override
  String get hoyVerProgreso => 'Ver progreso';
}
