/// Diálogo de confirmación compartido (sustituir o borrar, RC-5).
library;

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

/// Muestra [pregunta] con **Cancelar** y el botón [accion]. Devuelve `true`
/// solo si se confirma.
Future<bool> confirmar(
  BuildContext context, {
  required String pregunta,
  required String accion,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        return AlertDialog(
          content: Text(pregunta),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.comunCancelar),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(accion),
            ),
          ],
        );
      },
    ) ??
    false;
