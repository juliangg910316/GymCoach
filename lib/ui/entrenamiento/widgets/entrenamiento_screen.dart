/// Pestaña Hoy (spec 003): el entrenamiento del día mostrado, o lo
/// previsto en la rutina, con la elección del día.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/fechas.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../l10n/app_localizations.dart';
import '../../../routing/route_names.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../view_model/entrenamiento_cubit.dart';
import '../view_model/entrenamiento_state.dart';
import 'tarjeta_ejercicio.dart';

/// Pestaña Hoy (RF-1 a RF-8, RF-11 a RF-19, RF-23, RF-29 y RF-30).
class EntrenamientoScreen extends StatelessWidget {
  const EntrenamientoScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<EntrenamientoCubit, EntrenamientoState>(
        listenWhen: (antes, ahora) => !antes.falloGuardar && ahora.falloGuardar,
        listener: (context, _) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).comunErrorGuardar),
          ),
        ),
        builder: (context, state) => Scaffold(
          appBar: _BarraDia(state: state),
          body: switch (state.status) {
            EntrenamientoStatus.cargando => const Center(
              child: CircularProgressIndicator(),
            ),
            EntrenamientoStatus.error => EstadoError(
              onReintentar: context.read<EntrenamientoCubit>().cargar,
            ),
            EntrenamientoStatus.listo => _Contenido(state: state),
          },
        ),
      );
}

/// Flechas, fecha (abre el calendario), botón Hoy (RF-2 a RF-5) y botón
/// Asistencia (spec 004, RF-1) y Peso corporal (spec 005, RF-1).
class _BarraDia extends StatelessWidget implements PreferredSizeWidget {
  const _BarraDia({required this.state});

  final EntrenamientoState state;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Future<void> _elegirFecha(BuildContext context) async {
    final (dia, hoy) = (state.dia, state.hoy);
    if (dia == null || hoy == null) return;
    final cubit = context.read<EntrenamientoCubit>();
    final elegida = await showDatePicker(
      context: context,
      initialDate: dia,
      // El calendario necesita un primer día (plan §10, D-10).
      firstDate: DateTime(2000),
      lastDate: hoy,
    );
    if (elegida != null && !cubit.isClosed) await cubit.irA(elegida);
  }

  /// Abre la asistencia en el mes de [dia] y, si vuelve con un día
  /// tocado, lo muestra (spec 004, RF-1 y RF-2; plan §10, D-5).
  Future<void> _abrirAsistencia(BuildContext context, DateTime dia) async {
    final cubit = context.read<EntrenamientoCubit>();
    final elegido = await Navigator.of(context)
        .pushNamed<DateTime>(RouteNames.asistencia, arguments: dia);
    if (elegido != null && !cubit.isClosed) await cubit.irA(elegido);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<EntrenamientoCubit>();
    final (dia, hoy) = (state.dia, state.hoy);
    final idioma = Localizations.localeOf(context).languageCode;
    final fecha = dia == null ? '' : formatearFechaLarga(dia, idioma);
    return AppBar(
      leading: IconButton(
        tooltip: l10n.hoyDiaAnterior,
        icon: const Icon(Icons.chevron_left),
        onPressed: dia == null ? null : () => cubit.irA(sumarDias(dia, -1)),
      ),
      title: InkWell(
        onTap: () => _elegirFecha(context),
        child: Text(
          dia == null
              ? l10n.navHoy
              : state.esHoy
              ? l10n.hoyCabeceraHoy(fecha)
              : fecha,
        ),
      ),
      actions: [
        IconButton(
          tooltip: l10n.asistenciaTitulo,
          icon: const Icon(Icons.calendar_month),
          onPressed: dia == null ? null : () => _abrirAsistencia(context, dia),
        ),
        IconButton(
          tooltip: l10n.cuerpoTitulo,
          icon: const Icon(Icons.monitor_weight),
          onPressed: () => Navigator.of(context).pushNamed(RouteNames.cuerpo),
        ),
        if (!state.esHoy && hoy != null)
          TextButton(
            onPressed: () => cubit.irA(hoy),
            child: Text(l10n.hoyVolverHoy),
          ),
        IconButton(
          tooltip: l10n.hoyDiaSiguiente,
          icon: const Icon(Icons.chevron_right),
          onPressed: state.puedeAvanzar && dia != null
              ? () => cubit.irA(sumarDias(dia, 1))
              : null,
        ),
      ],
    );
  }
}

/// Día de la rutina, marca Entrenado y los ejercicios (o un mensaje).
class _Contenido extends StatelessWidget {
  const _Contenido({required this.state});

  final EntrenamientoState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<EntrenamientoCubit>();
    final records = state.seriesConRecord;
    final resumen = _resumen(l10n);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (resumen != null || state.entrenado)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Dimens.margen,
              Dimens.separacion,
              Dimens.margen,
              0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    resumen ?? '',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (state.entrenado)
                  Chip(
                    avatar: const Icon(Icons.check_circle),
                    label: Text(l10n.hoyEntrenado),
                  ),
              ],
            ),
          ),
        Expanded(
          child: state.ejercicios.isEmpty
              ? _SinEjercicios(state: state)
              : ListView(
                  padding: const EdgeInsets.all(Dimens.separacion),
                  children: [
                    for (final (i, realizado) in state.ejercicios.indexed)
                      TarjetaEjercicio(
                        key: ValueKey(state.clavesEjercicio[i]),
                        realizado: realizado,
                        unidadPeso: state.unidadPeso,
                        ultimaVez: state.ultimasVeces[realizado.ejercicio.id],
                        clavesSerie: state.clavesSerie[i],
                        errorEn: (serie) => state.errorEn(i, serie),
                        puedeAnadirSerie: state.puedeAnadirSerie(i),
                        onValores: (serie, {required peso, required reps}) =>
                            cubit.cambiarValores(
                              i,
                              serie,
                              peso: peso,
                              reps: reps,
                            ),
                        onHecha: (serie, {required hecha}) =>
                            cubit.marcar(i, serie, hecha: hecha),
                        onQuitarSerie: (serie) => cubit.quitarSerie(i, serie),
                        onAnadirSerie: () => cubit.anadirSerie(i),
                        onQuitar: () => cubit.quitarEjercicio(i),
                        onVerProgreso: () => Navigator.of(context).pushNamed(
                          RouteNames.progreso,
                          arguments: realizado.ejercicio,
                        ),
                        esRecord: (serie) =>
                            records.contains((ejercicio: i, serie: serie)),
                      ),
                    const _AnadirEjercicio(),
                  ],
                ),
        ),
      ],
    );
  }

  /// "Pecho · Semana 2", "Semana 2" o "Pecho" según lo previsto (RF-2).
  String? _resumen(AppLocalizations l10n) {
    final previsto = state.previsto;
    if (previsto == null) return null;
    final nombre = previsto.nombre;
    final mensual = state.tipoRutina == TipoRutina.mensual;
    return switch ((nombre, mensual)) {
      (final nombre?, true) => l10n.hoyNombreYSemana(nombre, previsto.semana),
      (null, true) => l10n.rutinaSemana(previsto.semana),
      (final nombre?, false) => nombre,
      (null, false) => null,
    };
  }
}

/// Mensaje cuando no hay ejercicios (RF-8, RF-23, RC-2).
class _SinEjercicios extends StatelessWidget {
  const _SinEjercicios({required this.state});

  final EntrenamientoState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final mensaje = state.guardado
        ? l10n.hoySinEjercicios
        : state.tipoRutina == null
        ? l10n.hoySinRutina
        : l10n.hoyDescanso;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          EstadoVacio(icono: Icons.fitness_center, mensaje: mensaje),
          const _AnadirEjercicio(),
        ],
      ),
    );
  }
}

/// Botón Añadir ejercicio: abre el selector de ejercicios y añade el
/// elegido al final (RF-20). Se desactiva con 20 ejercicios.
class _AnadirEjercicio extends StatelessWidget {
  const _AnadirEjercicio();

  Future<void> _anadir(BuildContext context) async {
    final cubit = context.read<EntrenamientoCubit>();
    final elegido = await Navigator.of(context)
        .pushNamed<Ejercicio>(RouteNames.selectorEjercicio);
    if (elegido != null && !cubit.isClosed) {
      await cubit.anadirEjercicio(elegido);
    }
  }

  @override
  Widget build(BuildContext context) {
    final puede = context.select(
      (EntrenamientoCubit c) => c.state.puedeAnadirEjercicio,
    );
    return Padding(
      padding: const EdgeInsets.all(Dimens.separacion),
      child: Center(
        child: FilledButton.icon(
          onPressed: puede ? () => _anadir(context) : null,
          icon: const Icon(Icons.add),
          label: Text(AppLocalizations.of(context).diaRutinaAnadir),
        ),
      ),
    );
  }
}
