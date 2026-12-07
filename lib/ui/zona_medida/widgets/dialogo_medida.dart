/// Diálogo para editar o borrar una medida (spec 006, RF-15 y RF-16):
/// fecha hasta hoy y valor en la unidad elegida, validado con el dominio.
///
/// Pide aquí mismo las confirmaciones de sustituir y de borrar, y devuelve
/// la acción elegida; guarda la pantalla con su Cubit.
library;

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/medidas_corporales.dart';
import '../../../domain/models/medida.dart';
import '../../../domain/models/unidades.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/confirmar.dart';
import '../../medidas/widgets/nombre_zona.dart';

part 'dialogo_medida.freezed.dart';

/// Lo que el usuario eligió en el diálogo.
@freezed
sealed class AccionMedida with _$AccionMedida {
  /// Guardar [medida]; [texto] es lo escrito, por si hay que volver a
  /// abrir el diálogo tras un fallo (RF-21).
  const factory AccionMedida.guardar({
    required Medida medida,
    required String texto,
  }) = GuardarMedida;

  /// Borrar la medida que se estaba editando (ya confirmado).
  const factory AccionMedida.borrar() = BorrarMedida;
}

/// Formulario de una medida existente ([original]).
class DialogoMedida extends StatefulWidget {
  const DialogoMedida({
    required this.unidad,
    required this.hoy,
    required this.original,
    required this.diaOcupado,
    this.dia,
    this.texto,
    super.key,
  });

  final UnidadMedida unidad;
  final DateTime hoy;
  final Medida original;

  /// `true` si ese día ya tiene otra medida de la zona (RF-15).
  final bool Function(DateTime dia) diaOcupado;

  /// Fecha y texto con los que se vuelve a abrir tras un fallo.
  final DateTime? dia;
  final String? texto;

  /// Muestra el diálogo y devuelve la acción, o `null` si se cancela.
  static Future<AccionMedida?> mostrar(
    BuildContext context,
    DialogoMedida dialogo,
  ) => showDialog<AccionMedida>(context: context, builder: (_) => dialogo);

  @override
  State<DialogoMedida> createState() => _DialogoMedidaState();
}

class _DialogoMedidaState extends State<DialogoMedida> {
  late DateTime _dia = widget.dia ?? widget.original.dia;
  final _valor = TextEditingController();
  MedidaNoValida? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_valor.text.isEmpty) {
      final idioma = Localizations.localeOf(context).languageCode;
      _valor.text =
          widget.texto ??
          formatearMedidaEditable(
            widget.original.valorCm,
            widget.unidad,
            idioma,
          );
    }
  }

  @override
  void dispose() {
    _valor.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _dia,
      firstDate: DateTime(2000),
      lastDate: widget.hoy,
    );
    if (elegida != null && mounted) setState(() => _dia = elegida);
  }

  Future<void> _guardar() async {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    switch (validarMedida(_valor.text, widget.unidad)) {
      case final MedidaNoValida error:
        setState(() => _error = error);
      case MedidaValida(:final valorCm):
        setState(() => _error = null);
        if (widget.diaOcupado(_dia) &&
            !await confirmar(
              context,
              pregunta: l10n.medidasSustituirPregunta(
                formatearFechaCorta(_dia, idioma),
                nombreZona(widget.original.zona, l10n),
              ),
              accion: l10n.pesoSustituir,
            )) {
          return;
        }
        if (!mounted) return;
        Navigator.of(context).pop(
          AccionMedida.guardar(
            medida: widget.original.copyWith(dia: _dia, valorCm: valorCm),
            texto: _valor.text,
          ),
        );
    }
  }

  Future<void> _borrar() async {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final confirmado = await confirmar(
      context,
      pregunta: l10n.medidasBorrarPregunta(
        nombreZona(widget.original.zona, l10n),
        formatearFechaCorta(widget.original.dia, idioma),
      ),
      accion: l10n.pesoBorrar,
    );
    if (confirmado && mounted) {
      Navigator.of(context).pop(const AccionMedida.borrar());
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
      title: Text(l10n.medidasEditar),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.pesoCampoFecha,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: _elegirFecha,
              icon: const Icon(Icons.calendar_today),
              label: Text(formatearFechaCorta(_dia, idioma)),
            ),
          ),
          const SizedBox(height: Dimens.separacion),
          TextField(
            controller: _valor,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onSubmitted: (_) => _guardar(),
            decoration: InputDecoration(
              labelText: nombreZona(widget.original.zona, l10n),
              suffixText: simboloMedida(widget.unidad),
              errorText: error == null
                  ? null
                  : l10n.medidasErrorRango(
                      formatearNumero(error.min, idioma),
                      formatearNumero(error.max, idioma),
                      simboloMedida(widget.unidad),
                    ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _borrar,
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          child: Text(l10n.pesoBorrar),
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
