/// Tarjeta de un ejercicio del entrenamiento con sus series (spec 003).
library;

import 'package:flutter/material.dart';

import '../../../domain/models/entrenamiento.dart';
import '../../../domain/models/unidades.dart';
import '../../../l10n/app_localizations.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/textos_dominio.dart';
import 'fila_serie.dart';

/// Nombre del ejercicio, cabecera de columnas y una fila por serie.
class TarjetaEjercicio extends StatelessWidget {
  const TarjetaEjercicio({
    required this.realizado,
    required this.unidadPeso,
    super.key,
  });

  final EjercicioRealizado realizado;
  final UnidadPeso unidadPeso;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final estilo = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.margen),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              nombreEjercicio(l10n, realizado.ejercicio),
              style: estilo.titleMedium,
            ),
            const SizedBox(height: Dimens.separacion),
            Row(
              children: [
                SizedBox(
                  width: Dimens.zonaTactilMinima,
                  child: Text(
                    l10n.hoyColSerie,
                    textAlign: TextAlign.center,
                    style: estilo.labelMedium,
                  ),
                ),
                Expanded(
                  child: Text(l10n.hoyColPeso, style: estilo.labelMedium),
                ),
                const SizedBox(width: Dimens.separacion),
                Expanded(
                  child: Text(l10n.hoyColReps, style: estilo.labelMedium),
                ),
                const SizedBox(width: Dimens.zonaTactilMinima),
              ],
            ),
            for (final (i, serie) in realizado.series.indexed)
              FilaSerie(numero: i + 1, serie: serie, unidadPeso: unidadPeso),
          ],
        ),
      ),
    );
  }
}
