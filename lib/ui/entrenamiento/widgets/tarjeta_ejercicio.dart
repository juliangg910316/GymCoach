/// Tarjeta de un ejercicio del entrenamiento con sus series (spec 003).
library;

import 'package:flutter/material.dart';

import '../../../domain/models/entrenamiento.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/validaciones_entrenamiento.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/textos_dominio.dart';
import 'fila_serie.dart';

/// Nombre del ejercicio, cabecera de columnas, una fila por serie y
/// **Añadir serie**. Recibe callbacks con la posición de la serie.
class TarjetaEjercicio extends StatelessWidget {
  const TarjetaEjercicio({
    required this.realizado,
    required this.unidadPeso,
    required this.clavesSerie,
    required this.errorEn,
    required this.puedeAnadirSerie,
    required this.onValores,
    required this.onHecha,
    required this.onQuitarSerie,
    required this.onAnadirSerie,
    required this.onQuitar,
    required this.onVerProgreso,
    this.esRecord = _sinRecord,
    this.ultimaVez,
    super.key,
  });

  final EjercicioRealizado realizado;
  final UnidadPeso unidadPeso;

  /// Lo hecho la última vez en este ejercicio, o `null` (RF-24).
  final UltimaVez? ultimaVez;

  /// Claves estables de las series, para sus `Key` (D-8).
  final List<int> clavesSerie;

  /// Errores de la serie en la posición dada, o `null`.
  final SerieConErrores? Function(int serie) errorEn;
  final bool puedeAnadirSerie;
  final void Function(int serie, {required String peso, required String reps})
  onValores;
  final void Function(int serie, {required bool hecha}) onHecha;
  final void Function(int serie) onQuitarSerie;
  final VoidCallback onAnadirSerie;

  /// Quita el ejercicio (la confirmación ya la pide esta tarjeta, RF-22).
  final VoidCallback onQuitar;

  /// Abre el progreso del ejercicio (spec 007, RF-1, RF-2).
  final VoidCallback onVerProgreso;

  /// `true` si la serie en la posición dada tiene un récord vigente
  /// (spec 007, RF-14).
  final bool Function(int serie) esRecord;

  static bool _sinRecord(int _) => false;

  /// «La última vez (12 ene): 60 kg × 8 · × 12» en el idioma y la unidad
  /// activos (RF-24).
  String _lineaUltimaVez(BuildContext context, UltimaVez ultima) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final series = lineaSeries(l10n, ultima.series, unidadPeso, idioma);
    return l10n.hoyUltimaVez(formatearFechaCorta(ultima.dia, idioma), series);
  }

  /// Pide confirmación si hay series hechas y quita el ejercicio (RC-5).
  Future<void> _quitar(BuildContext context) async {
    if (realizado.series.any((s) => s.hecha)) {
      final l10n = AppLocalizations.of(context);
      final confirmado = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(
            l10n.hoyConfirmarQuitar(nombreEjercicio(l10n, realizado.ejercicio)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.comunCancelar),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.hoyQuitar),
            ),
          ],
        ),
      );
      if (confirmado != true) return;
    }
    onQuitar();
  }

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
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: onVerProgreso,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: Dimens.zonaTactilMinima,
                      ),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          nombreEjercicio(l10n, realizado.ejercicio),
                          style: estilo.titleMedium,
                        ),
                      ),
                    ),
                  ),
                ),
                PopupMenuButton<void>(
                  icon: const Icon(Icons.more_vert),
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      onTap: onVerProgreso,
                      child: Text(l10n.hoyVerProgreso),
                    ),
                    PopupMenuItem(
                      onTap: () => _quitar(context),
                      child: Text(l10n.hoyQuitarEjercicio),
                    ),
                  ],
                ),
              ],
            ),
            if (ultimaVez case final ultima?)
              Text(
                _lineaUltimaVez(context, ultima),
                style: estilo.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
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
                const SizedBox(width: Dimens.zonaTactilMinima * 2),
              ],
            ),
            for (final (i, serie) in realizado.series.indexed)
              FilaSerie(
                key: ValueKey(clavesSerie[i]),
                numero: i + 1,
                serie: serie,
                unidadPeso: unidadPeso,
                errores: errorEn(i),
                record: esRecord(i),
                onValores: ({required peso, required reps}) =>
                    onValores(i, peso: peso, reps: reps),
                onHecha: (hecha) => onHecha(i, hecha: hecha),
                onQuitar: () => onQuitarSerie(i),
              ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: puedeAnadirSerie ? onAnadirSerie : null,
                icon: const Icon(Icons.add),
                label: Text(l10n.hoyAnadirSerie),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
