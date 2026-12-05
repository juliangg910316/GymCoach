/// Fila de una serie del entrenamiento: número, peso, repeticiones y si
/// está hecha (RF-11 de la spec 003).
library;

import 'package:flutter/material.dart';

import '../../../domain/models/entrenamiento.dart';
import '../../../domain/models/unidades.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';

/// Una serie con sus campos. Los campos guardan su propio texto (estado
/// efímero de la interfaz) y solo se rellenan desde [serie] mientras no se
/// están editando.
class FilaSerie extends StatefulWidget {
  const FilaSerie({
    required this.numero,
    required this.serie,
    required this.unidadPeso,
    super.key,
  });

  /// Número de la serie (desde 1).
  final int numero;
  final Serie serie;
  final UnidadPeso unidadPeso;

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        SizedBox(
          width: Dimens.zonaTactilMinima,
          child: Text('${widget.numero}', textAlign: TextAlign.center),
        ),
        Expanded(
          child: TextField(
            controller: _peso,
            focusNode: _focoPeso,
            enabled: false,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              isDense: true,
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
            enabled: false,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(isDense: true),
          ),
        ),
        Checkbox(value: widget.serie.hecha, onChanged: null),
      ],
    );
  }
}
