/// Pantalla de progreso de un ejercicio (spec 007, RF-4 a RF-13): récords,
/// gráfica por sesión e historial. Es solo de consulta.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/progreso.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../../core/ui/grafica_serie.dart';
import '../../core/ui/selector_periodo.dart';
import '../../core/ui/textos_dominio.dart';
import '../view_model/progreso_cubit.dart';
import '../view_model/progreso_state.dart';

/// Pantalla del progreso de un ejercicio.
class ProgresoScreen extends StatelessWidget {
  const ProgresoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<ProgresoCubit, ProgresoState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: switch (state.ejercicio) {
            final ejercicio? => Text(nombreEjercicio(l10n, ejercicio)),
            null => null,
          },
        ),
        body: switch (state) {
          ProgresoState(status: ProgresoStatus.error, :final ejercicio?) =>
            EstadoError(
              onReintentar: () =>
                  context.read<ProgresoCubit>().cargar(ejercicio),
            ),
          ProgresoState(status: ProgresoStatus.listo, :final records?) =>
            _Contenido(state: state, records: records),
          ProgresoState(status: ProgresoStatus.listo) => EstadoVacio(
            icono: Icons.show_chart,
            mensaje: l10n.progresoVacio,
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}

/// Récords, gráfica (o mensaje) e historial (RF-5).
class _Contenido extends StatelessWidget {
  const _Contenido({required this.state, required this.records});

  final ProgresoState state;
  final Records records;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final estilo = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(Dimens.margen),
      children: [
        Text(l10n.progresoRecords, style: estilo.titleMedium),
        _Records(state: state, records: records),
        const SizedBox(height: Dimens.margen),
        _Grafica(state: state),
        const SizedBox(height: Dimens.margen),
        Text(l10n.progresoHistorial, style: estilo.titleMedium),
        _Historial(state: state),
      ],
    );
  }
}

/// Los récords con su valor y su fecha (RF-6, RF-7, RF-17).
class _Records extends StatelessWidget {
  const _Records({required this.state, required this.records});

  final ProgresoState state;
  final Records records;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    String peso(double kg) => formatearPeso(kg, state.unidad, idioma);
    String serie(RecordSerie r) =>
        lineaSeries(l10n, [r.serie], state.unidad, idioma);
    String fecha(DateTime dia) => formatearFechaCorta(dia, idioma);
    String linea(List<String> piezas) => piezas.join(separadorLinea);

    final filas = switch (records) {
      RecordsConPeso(:final pesoMaximo, :final mejor1Rm, :final mayorVolumen) =>
        [
          (
            l10n.progresoPesoMaximo,
            linea([serie(pesoMaximo), fecha(pesoMaximo.dia)]),
          ),
          (
            l10n.progresoMejor1Rm,
            linea([peso(mejor1Rm.valor), serie(mejor1Rm), fecha(mejor1Rm.dia)]),
          ),
          (
            l10n.progresoMayorVolumen,
            linea([peso(mayorVolumen.valor), fecha(mayorVolumen.dia)]),
          ),
        ],
      RecordsPesoCorporal(:final maxReps, :final masRepsSesion) => [
        (
          l10n.progresoMaxReps,
          linea([l10n.progresoReps(maxReps.valor.round()), fecha(maxReps.dia)]),
        ),
        (
          l10n.progresoRepsSesion,
          linea([
            l10n.progresoReps(masRepsSesion.valor.round()),
            fecha(masRepsSesion.dia),
          ]),
        ),
      ],
    };
    return Column(
      children: [
        for (final (titulo, valor) in filas)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.emoji_events_outlined),
            title: Text(titulo),
            subtitle: Text(valor),
          ),
      ],
    );
  }
}

/// Selector de periodo y gráfica, o el mensaje de RF-9.
class _Grafica extends StatelessWidget {
  const _Grafica({required this.state});

  final ProgresoState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final puntos = state.puntos;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SelectorPeriodo(
          periodo: state.periodo,
          onCambiar: context.read<ProgresoCubit>().cambiarPeriodo,
        ),
        const SizedBox(height: Dimens.margen),
        if (puntos.length >= 2)
          GraficaSerie(
            puntos: puntos,
            // Peso en la unidad elegida o, en peso corporal, repeticiones
            // (D-7).
            formatear: state.esDePesoCorporal
                ? (valor) => l10n.progresoReps(valor.round())
                : (valor) => formatearPesoEnUnidad(valor, state.unidad, idioma),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimens.margen),
            child: Text(
              l10n.progresoGraficaSinDatos,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}

/// Sesiones de la más reciente a la más antigua, sin acciones (RF-11,
/// RF-13).
class _Historial extends StatelessWidget {
  const _Historial({required this.state});

  final ProgresoState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    return Column(
      children: [
        for (final sesion in state.historial)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(formatearFechaCorta(sesion.dia, idioma)),
            subtitle: Text(
              lineaSeries(l10n, sesion.series, state.unidad, idioma),
            ),
          ),
      ],
    );
  }
}
