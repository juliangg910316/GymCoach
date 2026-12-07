/// Selector del periodo de las gráficas de evolución: 30 días, 90 días o
/// todo (peso, spec 005, RF-5; medidas, spec 006, RF-7).
library;

import 'package:flutter/material.dart';

import '../../../domain/periodo_grafica.dart';
import '../../../l10n/app_localizations.dart';

/// Botones segmentados con el [periodo] elegido.
class SelectorPeriodo extends StatelessWidget {
  const SelectorPeriodo({
    required this.periodo,
    required this.onCambiar,
    super.key,
  });

  final PeriodoGrafica periodo;

  final ValueChanged<PeriodoGrafica> onCambiar;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SegmentedButton<PeriodoGrafica>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(
          value: PeriodoGrafica.dias30,
          label: Text(l10n.pesoPeriodo30),
        ),
        ButtonSegment(
          value: PeriodoGrafica.dias90,
          label: Text(l10n.pesoPeriodo90),
        ),
        ButtonSegment(
          value: PeriodoGrafica.todo,
          label: Text(l10n.pesoPeriodoTodo),
        ),
      ],
      selected: {periodo},
      onSelectionChanged: (elegido) => onCambiar(elegido.single),
    );
  }
}
