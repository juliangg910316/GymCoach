/// Pantalla de asistencia (spec 004): calendario del mes con la marca de
/// cada día, leyenda, adherencia del mes y de las últimas 4 semanas y racha.
///
/// Se abre desde la pestaña Hoy y, al tocar un día, se cierra devolviéndolo
/// (plan §10, D-5).
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/asistencia.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_dia_visual.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../view_model/asistencia_cubit.dart';
import '../view_model/asistencia_state.dart';
import 'calendario_mes.dart';

/// Pantalla de asistencia (RF-2 a RF-9, RF-12 a RF-14).
class AsistenciaScreen extends StatelessWidget {
  const AsistenciaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.asistenciaTitulo)),
      body: BlocBuilder<AsistenciaCubit, AsistenciaState>(
        builder: (context, state) => switch (state) {
          AsistenciaState(status: AsistenciaStatus.cargando) => const Center(
            child: CircularProgressIndicator(),
          ),
          AsistenciaState(status: AsistenciaStatus.error, :final mes?) =>
            EstadoError(
              onReintentar: () =>
                  context.read<AsistenciaCubit>().cargar(mes: mes),
            ),
          AsistenciaState(sinDatos: true) => EstadoVacio(
            icono: Icons.calendar_month,
            mensaje: l10n.asistenciaVacio,
          ),
          AsistenciaState(:final mes?, :final hoy?) => ListView(
            padding: const EdgeInsets.all(Dimens.margen),
            children: [
              _CabeceraMes(state: state, mes: mes),
              const SizedBox(height: Dimens.separacion),
              CalendarioMes(
                semanas: state.semanas,
                hoy: hoy,
                onDia: (dia) => Navigator.of(context).pop(dia),
              ),
              const SizedBox(height: Dimens.margen),
              const _Leyenda(),
              const SizedBox(height: Dimens.margen),
              _Resumen(state: state),
            ],
          ),
          _ => const SizedBox.shrink(),
        },
      ),
    );
  }
}

/// Nombre del mes con las flechas de mes anterior y siguiente (RF-3, RF-6).
class _CabeceraMes extends StatelessWidget {
  const _CabeceraMes({required this.state, required this.mes});

  final AsistenciaState state;
  final DateTime mes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<AsistenciaCubit>();
    final idioma = Localizations.localeOf(context).languageCode;
    return Row(
      children: [
        IconButton(
          tooltip: l10n.asistenciaMesAnterior,
          icon: const Icon(Icons.chevron_left),
          onPressed: cubit.mesAnterior,
        ),
        Expanded(
          child: Text(
            formatearMes(mes, idioma),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        IconButton(
          tooltip: l10n.asistenciaMesSiguiente,
          icon: const Icon(Icons.chevron_right),
          onPressed: state.puedeAvanzarMes ? cubit.mesSiguiente : null,
        ),
      ],
    );
  }
}

/// Los estados con su marca (RF-5).
class _Leyenda extends StatelessWidget {
  const _Leyenda();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    return Wrap(
      spacing: Dimens.margen,
      runSpacing: Dimens.separacion,
      children: [
        for (final estado in EstadoDia.values)
          if ((visualDeEstado(estado, colores), nombreDeEstado(estado, l10n))
              case (final visual?, final nombre?))
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(visual.icono, size: 18, color: visual.color),
                const SizedBox(width: 4),
                Text(nombre),
              ],
            ),
      ],
    );
  }
}

/// Adherencia del mes, últimas 4 semanas y racha (RF-7 a RF-9, RF-12).
class _Resumen extends StatelessWidget {
  const _Resumen({required this.state});

  final AsistenciaState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textos = Theme.of(context).textTheme;
    final mes = state.resumenMes;
    final porcentajeMes = mes.adherencia.porcentaje;
    final porcentaje4 = state.adherencia4Semanas.porcentaje;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.margen),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              porcentajeMes == null
                  ? l10n.asistenciaMesSinPrevistos
                  : l10n.asistenciaMesAdherencia(
                      porcentajeMes,
                      mes.adherencia.entrenados,
                      mes.adherencia.previstos,
                    ),
              style: textos.titleMedium,
            ),
            Text(l10n.asistenciaFaltasExtras(mes.faltas, mes.extras)),
            const SizedBox(height: Dimens.separacion),
            Text(
              porcentaje4 == null
                  ? l10n.asistencia4SemanasSinPrevistos
                  : l10n.asistencia4Semanas(porcentaje4),
            ),
            const SizedBox(height: Dimens.separacion),
            Row(
              children: [
                const Icon(Icons.local_fire_department),
                const SizedBox(width: 4),
                Text(
                  state.racha == 0
                      ? l10n.asistenciaSinRacha
                      : l10n.asistenciaRacha(state.racha),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
