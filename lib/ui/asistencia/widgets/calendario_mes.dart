/// Cuadrícula de un mes de la asistencia (spec 004, RF-2 a RF-4): las
/// iniciales de los días y una celda por día con su marca.
library;

import 'package:flutter/material.dart';

import '../../../domain/fechas.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_dia_visual.dart';
import '../view_model/asistencia_state.dart';

/// Calendario de lunes a domingo. Solo se pueden tocar hoy y los días
/// anteriores, que llaman a [onDia].
class CalendarioMes extends StatelessWidget {
  const CalendarioMes({
    required this.semanas,
    required this.hoy,
    required this.onDia,
    super.key,
  });

  final List<List<DiaCalendario?>> semanas;
  final DateTime hoy;
  final ValueChanged<DateTime> onDia;

  @override
  Widget build(BuildContext context) {
    final idioma = Localizations.localeOf(context).languageCode;
    final estilo = Theme.of(context).textTheme.labelMedium;
    return Column(
      children: [
        Row(
          children: [
            for (final inicial in inicialesDias(idioma))
              Expanded(
                child: ExcludeSemantics(
                  child: Center(child: Text(inicial, style: estilo)),
                ),
              ),
          ],
        ),
        const SizedBox(height: Dimens.separacion),
        for (final semana in semanas)
          Row(
            children: [
              for (final celda in semana)
                Expanded(
                  child: celda == null
                      ? const SizedBox(height: _altoCelda)
                      : _Celda(celda: celda, hoy: hoy, onDia: onDia),
                ),
            ],
          ),
      ],
    );
  }
}

const double _altoCelda = 56;

/// Número del día, su marca y un borde si es hoy.
class _Celda extends StatelessWidget {
  const _Celda({required this.celda, required this.hoy, required this.onDia});

  final DiaCalendario celda;
  final DateTime hoy;
  final ValueChanged<DateTime> onDia;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final esHoy = diasEntre(celda.dia, hoy) == 0;
    final tocable = diasEntre(celda.dia, hoy) >= 0;
    final visual = visualDeEstado(celda.estado, theme.colorScheme);
    final fecha = formatearFechaLarga(celda.dia, idioma);
    final nombre = nombreDeEstado(celda.estado, l10n);
    return Semantics(
      label: nombre == null ? fecha : l10n.asistenciaDiaEstado(fecha, nombre),
      container: true,
      button: tocable,
      excludeSemantics: true,
      child: InkWell(
        onTap: tocable ? () => onDia(celda.dia) : null,
        customBorder: const CircleBorder(),
        child: Container(
          height: _altoCelda,
          margin: const EdgeInsets.all(2),
          decoration: esHoy
              ? BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.colorScheme.primary,
                    width: 2,
                  ),
                )
              : null,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${celda.dia.day}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: esHoy ? FontWeight.bold : null,
                  color: tocable ? null : theme.colorScheme.outline,
                ),
              ),
              if (visual != null)
                Icon(visual.icono, size: 18, color: visual.color)
              else
                const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}
