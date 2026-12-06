/// Diálogo para añadir o editar un peso (spec 005, RF-10 a RF-16): fecha
/// hasta hoy y peso en la unidad elegida, validado con el dominio.
///
/// Pide aquí mismo las confirmaciones de sustituir y de borrar, y devuelve
/// la acción elegida; guarda la pantalla con su Cubit (plan §10, D-3).
library;

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/registro_peso.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/peso_corporal.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';

part 'dialogo_peso.freezed.dart';

/// Lo que el usuario eligió en el diálogo.
@freezed
sealed class AccionPeso with _$AccionPeso {
  /// Guardar [registro]; [texto] es lo escrito, por si hay que volver a
  /// abrir el diálogo tras un fallo (RF-22).
  const factory AccionPeso.guardar({
    required RegistroPeso registro,
    required String texto,
  }) = GuardarPeso;

  /// Borrar el registro que se estaba editando (ya confirmado).
  const factory AccionPeso.borrar() = BorrarPeso;
}

/// Formulario de un registro de peso. Con [original] edita ese registro.
class DialogoPeso extends StatefulWidget {
  const DialogoPeso({
    required this.unidad,
    required this.hoy,
    required this.diaOcupado,
    this.original,
    this.dia,
    this.texto,
    super.key,
  });

  final UnidadPeso unidad;
  final DateTime hoy;

  /// `true` si ese día ya tiene otro registro (RF-14).
  final bool Function(DateTime dia) diaOcupado;

  /// Registro que se edita; `null` al añadir.
  final RegistroPeso? original;

  /// Fecha y texto con los que se vuelve a abrir tras un fallo.
  final DateTime? dia;
  final String? texto;

  /// Muestra el diálogo y devuelve la acción, o `null` si se cancela.
  static Future<AccionPeso?> mostrar(
    BuildContext context,
    DialogoPeso dialogo,
  ) => showDialog<AccionPeso>(context: context, builder: (_) => dialogo);

  @override
  State<DialogoPeso> createState() => _DialogoPesoState();
}

class _DialogoPesoState extends State<DialogoPeso> {
  late DateTime _dia = widget.dia ?? widget.original?.dia ?? widget.hoy;
  final _peso = TextEditingController();
  PesoNoValido? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_peso.text.isEmpty) {
      final idioma = Localizations.localeOf(context).languageCode;
      _peso.text =
          widget.texto ??
          switch (widget.original) {
            final r? => formatearPesoEditable(
              r.pesoKg,
              widget.unidad,
              idioma,
              decimales: 1,
            ),
            null => '',
          };
    }
  }

  @override
  void dispose() {
    _peso.dispose();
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

  Future<bool> _confirmar(String pregunta, String accion) async =>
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

  Future<void> _guardar() async {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    switch (validarPeso(_peso.text, widget.unidad)) {
      case final PesoNoValido error:
        setState(() => _error = error);
      case PesoValido(:final pesoKg):
        setState(() => _error = null);
        if (widget.diaOcupado(_dia) &&
            !await _confirmar(
              l10n.pesoSustituirPregunta(formatearFechaCorta(_dia, idioma)),
              l10n.pesoSustituir,
            )) {
          return;
        }
        if (!mounted) return;
        Navigator.of(context).pop(
          AccionPeso.guardar(
            registro: RegistroPeso(dia: _dia, pesoKg: pesoKg),
            texto: _peso.text,
          ),
        );
    }
  }

  Future<void> _borrar() async {
    final original = widget.original;
    if (original == null) return;
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final confirmado = await _confirmar(
      l10n.pesoBorrarPregunta(formatearFechaCorta(original.dia, idioma)),
      l10n.pesoBorrar,
    );
    if (confirmado && mounted) {
      Navigator.of(context).pop(const AccionPeso.borrar());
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
      title: Text(widget.original == null ? l10n.pesoAnadir : l10n.pesoEditar),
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
        ],
      ),
      actions: [
        if (widget.original != null)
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
