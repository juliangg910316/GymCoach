/// Mensaje para una pantalla o lista sin datos (RC-2).
library;

import 'package:flutter/material.dart';

import '../themes/dimens.dart';

/// Icono y texto centrados que explican qué hacer cuando no hay datos.
class EstadoVacio extends StatelessWidget {
  const EstadoVacio({required this.icono, required this.mensaje, super.key});

  final IconData icono;
  final String mensaje;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.margen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icono,
              size: Dimens.iconoEstado,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: Dimens.margen),
            Text(
              mensaje,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
