/// Mensaje de error de carga con botón para reintentar (RC-1).
library;

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../themes/dimens.dart';

/// Error de carga comprensible con un botón Reintentar.
class EstadoError extends StatelessWidget {
  const EstadoError({required this.onReintentar, super.key});

  final VoidCallback onReintentar;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.margen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: Dimens.iconoEstado,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: Dimens.margen),
            Text(
              l10n.comunErrorCargar,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: Dimens.margen),
            FilledButton(
              onPressed: onReintentar,
              child: Text(l10n.comunReintentar),
            ),
          ],
        ),
      ),
    );
  }
}
