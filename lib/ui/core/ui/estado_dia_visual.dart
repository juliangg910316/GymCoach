/// Icono, color y nombre de cada estado de un día de la asistencia
/// (spec 004, RF-4 y RF-5), compartidos por el calendario y la leyenda para
/// que el color nunca sea la única pista.
library;

import 'package:flutter/material.dart';

import '../../../domain/asistencia.dart';
import '../../../l10n/app_localizations.dart';

/// Icono y color de [estado], o `null` si el día no lleva marca.
({IconData icono, Color color})? visualDeEstado(
  EstadoDia estado,
  ColorScheme colores,
) => switch (estado) {
  EstadoDia.entrenado => (icono: Icons.check_circle, color: colores.primary),
  EstadoDia.extra => (icono: Icons.add_circle, color: colores.tertiary),
  EstadoDia.falta => (icono: Icons.cancel, color: colores.error),
  EstadoDia.pendiente => (icono: Icons.schedule, color: colores.outline),
  EstadoDia.previsto => (
    icono: Icons.radio_button_unchecked,
    color: colores.outline,
  ),
  EstadoDia.ninguno => null,
};

/// Nombre de [estado] en el idioma activo, o `null` si no lleva marca.
String? nombreDeEstado(EstadoDia estado, AppLocalizations l10n) =>
    switch (estado) {
      EstadoDia.entrenado => l10n.asistenciaEntrenado,
      EstadoDia.extra => l10n.asistenciaExtra,
      EstadoDia.falta => l10n.asistenciaFalta,
      EstadoDia.pendiente => l10n.asistenciaPendiente,
      EstadoDia.previsto => l10n.asistenciaPrevisto,
      EstadoDia.ninguno => null,
    };
