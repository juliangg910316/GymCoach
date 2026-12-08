// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'GymCoach';

  @override
  String get navEjercicios => 'Exercícios';

  @override
  String get navAjustes => 'Ajustes';

  @override
  String get comunGuardar => 'Salvar';

  @override
  String get comunBorrar => 'Excluir';

  @override
  String get comunCancelar => 'Cancelar';

  @override
  String get comunErrorGuardar => 'Não foi possível salvar. Tente novamente.';

  @override
  String get comunErrorBorrar => 'Não foi possível excluir. Tente novamente.';

  @override
  String get comunErrorCargar => 'Não foi possível carregar os dados.';

  @override
  String get comunReintentar => 'Tentar novamente';

  @override
  String get ejerciciosBuscar => 'Buscar exercício';

  @override
  String get ejerciciosFiltroTodos => 'Todos';

  @override
  String get ejerciciosEtiquetaPropio => 'Próprio';

  @override
  String get ejerciciosAnadir => 'Adicionar exercício';

  @override
  String get ejerciciosSinResultados =>
      'Nenhum exercício encontrado. Altere a busca ou adicione um próprio.';

  @override
  String get ejercicioFormTituloNuevo => 'Novo exercício';

  @override
  String get ejercicioFormTituloEditar => 'Editar exercício';

  @override
  String get ejercicioFormNombre => 'Nome';

  @override
  String get ejercicioFormGrupo => 'Grupo muscular';

  @override
  String get ejercicioFormErrorNombreVacio => 'Digite um nome';

  @override
  String get ejercicioFormErrorNombreLargo => 'Máximo de 40 caracteres';

  @override
  String get ejercicioFormErrorNombreRepetido =>
      'Já existe um exercício com esse nome';

  @override
  String get ejercicioFormErrorGrupo => 'Escolha um grupo muscular';

  @override
  String ejercicioBorrarTitulo(String nombre) {
    return 'Excluir \"$nombre\"?';
  }

  @override
  String get ejercicioBorrarAvisoEnUso =>
      'É usado na sua rotina ou histórico: deixará de aparecer no catálogo, mas será mantido no histórico.';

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
  String get grupoPecho => 'Peito';

  @override
  String get grupoEspalda => 'Costas';

  @override
  String get grupoHombros => 'Ombros';

  @override
  String get grupoBiceps => 'Bíceps';

  @override
  String get grupoTriceps => 'Tríceps';

  @override
  String get grupoPiernas => 'Pernas';

  @override
  String get grupoGluteos => 'Glúteos';

  @override
  String get grupoAbdomen => 'Abdômen';

  @override
  String get ejercicioPressBanca => 'Supino reto';

  @override
  String get ejercicioPressInclinadoMancuernas =>
      'Supino inclinado com halteres';

  @override
  String get ejercicioAperturasMancuernas => 'Crucifixo com halteres';

  @override
  String get ejercicioFondosParalelas => 'Mergulho nas paralelas';

  @override
  String get ejercicioFlexiones => 'Flexão de braços';

  @override
  String get ejercicioDominadas => 'Barra fixa';

  @override
  String get ejercicioJalonPecho => 'Puxada frontal';

  @override
  String get ejercicioRemoBarra => 'Remada curvada com barra';

  @override
  String get ejercicioRemoMancuerna => 'Remada unilateral com halter';

  @override
  String get ejercicioRemoPoleaBaja => 'Remada baixa';

  @override
  String get ejercicioPressMilitar => 'Desenvolvimento militar';

  @override
  String get ejercicioElevacionesLaterales => 'Elevação lateral';

  @override
  String get ejercicioElevacionesFrontales => 'Elevação frontal';

  @override
  String get ejercicioPajaros => 'Crucifixo invertido';

  @override
  String get ejercicioCurlBarra => 'Rosca direta';

  @override
  String get ejercicioCurlMancuernas => 'Rosca alternada';

  @override
  String get ejercicioCurlMartillo => 'Rosca martelo';

  @override
  String get ejercicioExtensionTricepsPolea => 'Tríceps na polia';

  @override
  String get ejercicioPressFrances => 'Tríceps testa';

  @override
  String get ejercicioExtensionTricepsSobreCabeza => 'Tríceps francês';

  @override
  String get ejercicioSentadilla => 'Agachamento livre';

  @override
  String get ejercicioPrensaPiernas => 'Leg press';

  @override
  String get ejercicioPesoMuerto => 'Levantamento terra';

  @override
  String get ejercicioExtensionCuadriceps => 'Cadeira extensora';

  @override
  String get ejercicioCurlFemoral => 'Mesa flexora';

  @override
  String get ejercicioZancadas => 'Afundo';

  @override
  String get ejercicioElevacionTalones => 'Panturrilha em pé';

  @override
  String get ejercicioHipThrust => 'Elevação pélvica';

  @override
  String get ejercicioPesoMuertoRumano => 'Levantamento terra romeno';

  @override
  String get ejercicioPatadaGluteoPolea => 'Coice na polia';

  @override
  String get ejercicioAbduccionCadera => 'Cadeira abdutora';

  @override
  String get ejercicioPlancha => 'Prancha';

  @override
  String get ejercicioCrunch => 'Abdominal supra';

  @override
  String get ejercicioElevacionPiernasColgado => 'Elevação de pernas na barra';

  @override
  String get ejercicioRuedaAbdominal => 'Roda abdominal';

  @override
  String get navRutina => 'Rotina';

  @override
  String get comunAceptar => 'OK';

  @override
  String get comunDescartarCambios => 'Descartar as alterações?';

  @override
  String get comunDescartar => 'Descartar';

  @override
  String get rutinaSinRutina =>
      'Você ainda não tem uma rotina. Crie uma para planejar seus treinos.';

  @override
  String get rutinaCrear => 'Criar rotina';

  @override
  String get rutinaMenuEditar => 'Editar rotina';

  @override
  String get rutinaMenuNueva => 'Nova rotina';

  @override
  String get rutinaMenuBorrar => 'Excluir rotina';

  @override
  String rutinaConfirmarNueva(String nombre) {
    return 'A rotina \"$nombre\" será substituída. Seus treinos registrados não serão excluídos.';
  }

  @override
  String rutinaConfirmarBorrar(String nombre) {
    return 'Excluir a rotina \"$nombre\"? Seus treinos registrados não serão excluídos.';
  }

  @override
  String get rutinaCopiarSemana => 'Copiar a semana anterior';

  @override
  String rutinaConfirmarCopia(int n) {
    return 'O conteúdo da semana $n será substituído.';
  }

  @override
  String get rutinaErrorCopiar =>
      'Não foi possível copiar a semana. Tente novamente.';

  @override
  String get rutinaTipoSemanal => 'Semanal';

  @override
  String get rutinaTipoMensual => 'Mensal (4 semanas)';

  @override
  String rutinaSemana(int n) {
    return 'Semana $n';
  }

  @override
  String get rutinaHoy => 'Hoje';

  @override
  String rutinaEmpieza(String fecha) {
    return 'Começa em $fecha';
  }

  @override
  String get rutinaDescanso => 'Descanso';

  @override
  String rutinaNumEjercicios(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercícios',
      one: '1 exercício',
    );
    return '$_temp0';
  }

  @override
  String get diaLunes => 'Segunda-feira';

  @override
  String get diaMartes => 'Terça-feira';

  @override
  String get diaMiercoles => 'Quarta-feira';

  @override
  String get diaJueves => 'Quinta-feira';

  @override
  String get diaViernes => 'Sexta-feira';

  @override
  String get diaSabado => 'Sábado';

  @override
  String get diaDomingo => 'Domingo';

  @override
  String get rutinaFormTituloNueva => 'Nova rotina';

  @override
  String get rutinaFormTituloEditar => 'Editar rotina';

  @override
  String get rutinaFormNombre => 'Nome';

  @override
  String get rutinaFormTipo => 'Tipo';

  @override
  String get rutinaFormFechaInicio => 'Data de início';

  @override
  String diaRutinaTitulo(String dia, int n) {
    return '$dia · Semana $n';
  }

  @override
  String get diaRutinaNombre => 'Nome do dia (opcional)';

  @override
  String get diaRutinaAnadir => 'Adicionar exercício';

  @override
  String get diaRutinaSeries => 'Séries';

  @override
  String get diaRutinaReps => 'Repetições';

  @override
  String get diaRutinaPeso => 'Peso alvo';

  @override
  String diaRutinaResumen(int series, int reps) {
    return '$series × $reps';
  }

  @override
  String diaRutinaResumenConPeso(int series, int reps, String peso) {
    return '$series × $reps · $peso';
  }

  @override
  String get diaRutinaErrorSeries => 'Entre 1 e 10';

  @override
  String get diaRutinaErrorReps => 'Entre 1 e 100';

  @override
  String get diaRutinaErrorPeso => 'Peso inválido';

  @override
  String get diaRutinaQuitar => 'Remover';

  @override
  String get selectorEjercicioTitulo => 'Escolher exercício';

  @override
  String get ajustesIdioma => 'Idioma';

  @override
  String get ajustesIdiomaSistema => 'Idioma do sistema';

  @override
  String get idiomaEspanol => 'Español';

  @override
  String get idiomaPortugues => 'Português';

  @override
  String get idiomaIngles => 'English';

  @override
  String get navHoy => 'Hoje';

  @override
  String hoyCabeceraHoy(String fecha) {
    return 'Hoje · $fecha';
  }

  @override
  String get hoyVolverHoy => 'Hoje';

  @override
  String get hoyDiaAnterior => 'Dia anterior';

  @override
  String get hoyDiaSiguiente => 'Próximo dia';

  @override
  String hoyNombreYSemana(String nombre, int n) {
    return '$nombre · Semana $n';
  }

  @override
  String get hoyEntrenado => 'Treinado';

  @override
  String get hoySinRutina =>
      'Você ainda não tem uma rotina. Adicione exercícios para registrar seu treino.';

  @override
  String get hoyDescanso =>
      'Dia de descanso. Se for treinar mesmo assim, adicione um exercício.';

  @override
  String get hoySinEjercicios => 'Não há exercícios neste treino.';

  @override
  String get hoyColSerie => 'Série';

  @override
  String get hoyColPeso => 'Peso';

  @override
  String get hoyColReps => 'Reps';

  @override
  String get hoyAnadirSerie => 'Adicionar série';

  @override
  String hoySerieHecha(int n) {
    return 'Série $n feita';
  }

  @override
  String hoyQuitarSerie(int n) {
    return 'Remover série $n';
  }

  @override
  String get hoyQuitarEjercicio => 'Remover exercício';

  @override
  String hoyConfirmarQuitar(String ejercicio) {
    return 'Remover \"$ejercicio\" e as séries feitas?';
  }

  @override
  String get hoyQuitar => 'Remover';

  @override
  String hoyUltimaVez(String fecha, String series) {
    return 'Da última vez ($fecha): $series';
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
  String get asistenciaTitulo => 'Frequência';

  @override
  String get asistenciaEntrenado => 'Treinado';

  @override
  String get asistenciaExtra => 'Extra';

  @override
  String get asistenciaFalta => 'Falta';

  @override
  String get asistenciaPendiente => 'Pendente';

  @override
  String get asistenciaPrevisto => 'Previsto';

  @override
  String asistenciaMesAdherencia(
    int porcentaje,
    int entrenados,
    int previstos,
  ) {
    return 'Este mês: $porcentaje % · $entrenados de $previstos dias';
  }

  @override
  String get asistenciaMesSinPrevistos => 'Este mês: sem dias previstos';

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
      other: '$extras extras',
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
      'Últimas 4 semanas: sem dias previstos';

  @override
  String asistenciaRacha(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n semanas',
      one: '1 semana',
    );
    return 'Sequência: $_temp0';
  }

  @override
  String get asistenciaSinRacha => 'Sem sequência';

  @override
  String get asistenciaMesAnterior => 'Mês anterior';

  @override
  String get asistenciaMesSiguiente => 'Próximo mês';

  @override
  String get asistenciaVacio =>
      'Aqui você verá sua frequência quando criar uma rotina ou registrar um treino.';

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
    return '$cambio em 7 dias';
  }

  @override
  String pesoCambio30(String cambio) {
    return '$cambio em 30 dias';
  }

  @override
  String pesoDistanciaObjetivo(String distancia, String objetivo) {
    return 'A $distancia da meta ($objetivo)';
  }

  @override
  String get pesoObjetivoAlcanzado => 'Meta alcançada';

  @override
  String pesoObjetivoActual(String objetivo) {
    return 'Meta: $objetivo';
  }

  @override
  String get pesoPeriodo30 => '30 dias';

  @override
  String get pesoPeriodo90 => '90 dias';

  @override
  String get pesoPeriodoTodo => 'Tudo';

  @override
  String get pesoGraficaSinDatos =>
      'Registre pelo menos 2 pesos neste período para ver o gráfico.';

  @override
  String get pesoAnadir => 'Adicionar peso';

  @override
  String get pesoEditar => 'Editar peso';

  @override
  String get pesoCampoFecha => 'Data';

  @override
  String get pesoCampoPeso => 'Peso';

  @override
  String pesoErrorRango(String min, String max, String unidad) {
    return 'Entre $min e $max $unidad';
  }

  @override
  String pesoSustituirPregunta(String fecha) {
    return 'Já existe um peso de $fecha. Substituir?';
  }

  @override
  String get pesoSustituir => 'Substituir';

  @override
  String pesoBorrarPregunta(String fecha) {
    return 'Apagar o peso de $fecha?';
  }

  @override
  String get pesoBorrar => 'Apagar';

  @override
  String get pesoObjetivo => 'Peso meta';

  @override
  String get pesoQuitarObjetivo => 'Remover meta';

  @override
  String get pesoVacio =>
      'Você ainda não registrou seu peso. Toque em Adicionar peso para começar.';

  @override
  String get cuerpoTitulo => 'Corpo';

  @override
  String get cuerpoPestanaPeso => 'Peso';

  @override
  String get cuerpoPestanaMedidas => 'Medidas';

  @override
  String get medidasAnadir => 'Adicionar medidas';

  @override
  String get medidasVacio =>
      'Você ainda não registrou medidas. Toque em Adicionar medidas para começar.';

  @override
  String get zonaCuello => 'Pescoço';

  @override
  String get zonaHombros => 'Ombros';

  @override
  String get zonaPecho => 'Peito';

  @override
  String get zonaCintura => 'Cintura';

  @override
  String get zonaCadera => 'Quadril';

  @override
  String get zonaBrazoIzquierdo => 'Braço esquerdo';

  @override
  String get zonaBrazoDerecho => 'Braço direito';

  @override
  String get zonaAntebrazo => 'Antebraço';

  @override
  String get zonaMusloIzquierdo => 'Coxa esquerda';

  @override
  String get zonaMusloDerecho => 'Coxa direita';

  @override
  String get zonaGemelo => 'Panturrilha';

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
    return 'Entre $min e $max $unidad';
  }

  @override
  String get medidasNingunaEscrita => 'Escreva pelo menos uma medida.';

  @override
  String medidasSustituirPregunta(String fecha, String zonas) {
    return 'Já existem medidas de $fecha em: $zonas. Substituir?';
  }

  @override
  String get medidasGraficaSinDatos =>
      'Registre pelo menos 2 medidas neste período para ver o gráfico.';

  @override
  String get medidasEditar => 'Editar medida';

  @override
  String medidasBorrarPregunta(String zona, String fecha) {
    return 'Apagar a medida de $zona de $fecha?';
  }

  @override
  String get progresoRecords => 'Recordes';

  @override
  String get progresoPesoMaximo => 'Peso máximo';

  @override
  String get progresoMejor1Rm => 'Melhor 1RM estimado';

  @override
  String get progresoMayorVolumen => 'Maior volume';

  @override
  String get progresoMaxReps => 'Máximo de repetições';

  @override
  String get progresoRepsSesion => 'Mais repetições em uma sessão';

  @override
  String progresoReps(int n) {
    return '$n reps';
  }

  @override
  String get progresoHistorial => 'Histórico';

  @override
  String get progresoRecord => 'Recorde';

  @override
  String get progresoGraficaSinDatos =>
      'Treine este exercício pelo menos 2 dias neste período para ver o gráfico.';

  @override
  String get progresoVacio =>
      'Ainda não há séries feitas deste exercício. Marque-as como feitas em Hoje para ver seu progresso.';

  @override
  String get hoyVerProgreso => 'Ver progresso';
}
