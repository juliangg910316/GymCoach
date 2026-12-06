/// Diálogo del peso objetivo (spec 005, RF-17 y RF-18): mismo campo y
/// validación que el peso; vacío o **Quitar objetivo** lo quitan sin
/// confirmación.
library;

import 'package:flutter/material.dart';

import '../../../domain/models/unidades.dart';
import '../../../domain/peso_corporal.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';

/// Lo elegido en el diálogo: el objetivo en kg (`null` = quitarlo) y el
/// texto escrito, por si hay que volver a abrirlo tras un fallo.
typedef ObjetivoElegido = ({double? kg, String texto});

/// Formulario del peso objetivo. [objetivoKg] es el actual, si hay.
class DialogoObjetivo extends StatefulWidget {
  const DialogoObjetivo({
    required this.unidad,
    this.objetivoKg,
    this.texto,
    super.key,
  });

  final UnidadPeso unidad;
  final double? objetivoKg;

  /// Texto con el que se vuelve a abrir tras un fallo.
  final String? texto;

  /// Muestra el diálogo; devuelve `null` si se cancela.
  static Future<ObjetivoElegido?> mostrar(
    BuildContext context,
    DialogoObjetivo dialogo,
  ) => showDialog<ObjetivoElegido>(context: context, builder: (_) => dialogo);

  @override
  State<DialogoObjetivo> createState() => _DialogoObjetivoState();
}

class _DialogoObjetivoState extends State<DialogoObjetivo> {
  final _peso = TextEditingController();
  var _iniciado = false;
  PesoNoValido? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_iniciado) return;
    _iniciado = true;
    final idioma = Localizations.localeOf(context).languageCode;
    _peso.text =
        widget.texto ??
        switch (widget.objetivoKg) {
          final kg? => formatearPesoEditable(
            kg,
            widget.unidad,
            idioma,
            decimales: 1,
          ),
          null => '',
        };
  }

  @override
  void dispose() {
    _peso.dispose();
    super.dispose();
  }

  void _guardar() {
    if (_peso.text.trim().isEmpty) {
      Navigator.of(context).pop((kg: null, texto: ''));
      return;
    }
    switch (validarPeso(_peso.text, widget.unidad)) {
      case final PesoNoValido error:
        setState(() => _error = error);
      case PesoValido(:final pesoKg):
        Navigator.of(context).pop((kg: pesoKg, texto: _peso.text));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final error = _error;
    return AlertDialog(
      // Con el teclado abierto, el contenido se desplaza en lugar de
      // desbordarse.
      scrollable: true,
      title: Text(l10n.pesoObjetivo),
      content: TextField(
        controller: _peso,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onSubmitted: (_) => _guardar(),
        decoration: InputDecoration(
          labelText: l10n.pesoCampoPeso,
          suffixText: simboloPeso(widget.unidad),
          errorText: error == null
              ? null
              : l10n.pesoErrorRango(
                  formatearNumero(error.min, idioma),
                  formatearNumero(error.max, idioma),
                  simboloPeso(widget.unidad),
                ),
        ),
      ),
      actions: [
        if (widget.objetivoKg != null)
          TextButton(
            // Se devuelve lo escrito por si falla y hay que volver a abrirlo.
            onPressed: () =>
                Navigator.of(context).pop((kg: null, texto: _peso.text)),
            child: Text(l10n.pesoQuitarObjetivo),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.comunCancelar),
        ),
        FilledButton(onPressed: _guardar, child: Text(l10n.comunGuardar)),
      ],
    );
  }
}
