/// Fila de una serie del entrenamiento: número, peso, repeticiones y si
/// está hecha (RF-11 de la spec 003).
library;

import 'package:flutter/material.dart';

import '../../../domain/models/entrenamiento.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/validaciones_entrenamiento.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';

/// Una serie con sus campos. Los campos guardan su propio texto (estado
/// efímero de la interfaz) y solo se rellenan desde [serie] mientras no se
/// están editando. Recibe callbacks en vez de leer el Cubit (lección de la
/// spec 002).
class FilaSerie extends StatefulWidget {
  const FilaSerie({
    required this.numero,
    required this.serie,
    required this.unidadPeso,
    required this.onValores,
    required this.onHecha,
    required this.onQuitar,
    this.errores,
    this.record = false,
    super.key,
  });

  /// Número de la serie (desde 1).
  final int numero;
  final Serie serie;
  final UnidadPeso unidadPeso;

  /// Errores de los valores escritos; `null` si son válidos (RF-15).
  final SerieConErrores? errores;

  /// Se llama con el texto de los dos campos en cada cambio (RF-14).
  final void Function({required String peso, required String reps}) onValores;

  /// Marca o desmarca la serie (RF-12, RF-13).
  final ValueChanged<bool> onHecha;

  /// Quita la serie; solo se ofrece si no está hecha (RF-19).
  final VoidCallback onQuitar;

  /// `true` si la serie tiene un récord vigente de su ejercicio (spec 007,
  /// RF-14). Solo se muestra si está hecha.
  final bool record;

  @override
  State<FilaSerie> createState() => _FilaSerieState();
}

class _FilaSerieState extends State<FilaSerie> {
  final _peso = TextEditingController();
  final _reps = TextEditingController();
  final _focoPeso = FocusNode();
  final _focoReps = FocusNode();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _rellenar();
  }

  @override
  void didUpdateWidget(FilaSerie anterior) {
    super.didUpdateWidget(anterior);
    if (anterior.serie != widget.serie ||
        anterior.unidadPeso != widget.unidadPeso) {
      _rellenar();
    }
  }

  /// Copia el valor de la serie a los campos que no se están editando.
  void _rellenar() {
    final idioma = Localizations.localeOf(context).languageCode;
    final pesoKg = widget.serie.pesoKg;
    if (!_focoPeso.hasFocus) {
      _peso.text = pesoKg == null
          ? ''
          : formatearPesoEditable(pesoKg, widget.unidadPeso, idioma);
    }
    if (!_focoReps.hasFocus) _reps.text = '${widget.serie.reps}';
  }

  @override
  void dispose() {
    _peso.dispose();
    _reps.dispose();
    _focoPeso.dispose();
    _focoReps.dispose();
    super.dispose();
  }

  void _cambiado(String _) =>
      widget.onValores(peso: _peso.text, reps: _reps.text);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final errores = widget.errores;
    final hecha = widget.serie.hecha;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: Dimens.zonaTactilMinima,
          height: Dimens.zonaTactilMinima,
          child: Center(child: Text('${widget.numero}')),
        ),
        Expanded(
          child: TextField(
            controller: _peso,
            focusNode: _focoPeso,
            onChanged: _cambiado,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              isDense: true,
              errorText: errores?.errorPeso ?? false
                  ? l10n.diaRutinaErrorPeso
                  : null,
              suffixText: switch (widget.unidadPeso) {
                UnidadPeso.kg => l10n.unidadKg,
                UnidadPeso.lb => l10n.unidadLb,
              },
            ),
          ),
        ),
        const SizedBox(width: Dimens.separacion),
        Expanded(
          child: TextField(
            controller: _reps,
            focusNode: _focoReps,
            onChanged: _cambiado,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              isDense: true,
              errorText: errores?.errorReps ?? false
                  ? l10n.diaRutinaErrorReps
                  : null,
            ),
          ),
        ),
        Checkbox(
          value: hecha,
          semanticLabel: l10n.hoySerieHecha(widget.numero),
          // Con valores no válidos no se puede marcar (RF-15).
          onChanged: errores == null
              ? (valor) => widget.onHecha(valor ?? false)
              : null,
        ),
        SizedBox(
          width: Dimens.zonaTactilMinima,
          // Una serie hecha no se quita: primero se desmarca (RF-19). Su
          // hueco lleva el distintivo de récord (spec 007, D-5).
          child: hecha
              ? (widget.record ? const _Record() : null)
              : IconButton(
                  tooltip: l10n.hoyQuitarSerie(widget.numero),
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: widget.onQuitar,
                ),
        ),
      ],
    );
  }
}

/// Distintivo 🏆 de la serie con un récord vigente: icono con «Récord» en
/// el tooltip y en la semántica (D-5). El color no es la única pista.
class _Record extends StatelessWidget {
  const _Record();

  @override
  Widget build(BuildContext context) {
    final texto = AppLocalizations.of(context).progresoRecord;
    return SizedBox(
      height: Dimens.zonaTactilMinima,
      child: Tooltip(
        message: texto,
        excludeFromSemantics: true,
        child: Semantics(
          container: true,
          label: texto,
          child: ExcludeSemantics(
            child: Icon(
              Icons.emoji_events,
              color: Theme.of(context).colorScheme.tertiary,
            ),
          ),
        ),
      ),
    );
  }
}
