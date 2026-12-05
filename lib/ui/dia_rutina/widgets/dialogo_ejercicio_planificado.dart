/// Diálogo con las series, repeticiones y peso objetivo de un ejercicio
/// planificado (RF-15 a RF-18).
library;

import 'package:flutter/material.dart';

import '../../../domain/validaciones_rutina.dart';
import '../../../l10n/app_localizations.dart';
import '../../core/themes/dimens.dart';

/// Valida lo que escribe el usuario (lo hace el Cubit con el dominio).
typedef ValidarPlanificado = ValidacionPlanificado Function({
  required String series,
  required String reps,
  required String peso,
});

/// Diálogo que devuelve los datos válidos al aceptar, o `null` al cancelar.
class DialogoEjercicioPlanificado extends StatefulWidget {
  const DialogoEjercicioPlanificado({
    required this.titulo,
    required this.simboloPeso,
    required this.validar,
    this.series = '3',
    this.reps = '10',
    this.peso = '',
    super.key,
  });

  /// Nombre del ejercicio.
  final String titulo;

  /// `kg` o `lb`, según la preferencia.
  final String simboloPeso;
  final ValidarPlanificado validar;

  /// Valores iniciales: 3 series, 10 repeticiones y sin peso al añadir.
  final String series;
  final String reps;
  final String peso;

  /// Muestra el diálogo y devuelve los datos válidos o `null`.
  static Future<Valido?> mostrar(
    BuildContext context,
    DialogoEjercicioPlanificado dialogo,
  ) => showDialog<Valido>(context: context, builder: (_) => dialogo);

  @override
  State<DialogoEjercicioPlanificado> createState() =>
      _DialogoEjercicioPlanificadoState();
}

class _DialogoEjercicioPlanificadoState
    extends State<DialogoEjercicioPlanificado> {
  late final _series = TextEditingController(text: widget.series);
  late final _reps = TextEditingController(text: widget.reps);
  late final _peso = TextEditingController(text: widget.peso);
  var _errores = const ConErrores();

  @override
  void dispose() {
    _series.dispose();
    _reps.dispose();
    _peso.dispose();
    super.dispose();
  }

  void _aceptar() {
    final resultado = widget.validar(
      series: _series.text,
      reps: _reps.text,
      peso: _peso.text,
    );
    switch (resultado) {
      case Valido():
        Navigator.of(context).pop(resultado);
      case ConErrores():
        setState(() => _errores = resultado);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.titulo),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Campo(
              controller: _series,
              etiqueta: l10n.diaRutinaSeries,
              error: _errores.errorSeries ? l10n.diaRutinaErrorSeries : null,
            ),
            const SizedBox(height: Dimens.margen),
            _Campo(
              controller: _reps,
              etiqueta: l10n.diaRutinaReps,
              error: _errores.errorReps ? l10n.diaRutinaErrorReps : null,
            ),
            const SizedBox(height: Dimens.margen),
            _Campo(
              controller: _peso,
              etiqueta: l10n.diaRutinaPeso,
              error: _errores.errorPeso ? l10n.diaRutinaErrorPeso : null,
              sufijo: widget.simboloPeso,
              decimal: true,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.comunCancelar),
        ),
        TextButton(onPressed: _aceptar, child: Text(l10n.comunAceptar)),
      ],
    );
  }
}

/// Campo numérico del diálogo.
class _Campo extends StatelessWidget {
  const _Campo({
    required this.controller,
    required this.etiqueta,
    required this.error,
    this.sufijo,
    this.decimal = false,
  });

  final TextEditingController controller;
  final String etiqueta;
  final String? error;
  final String? sufijo;
  final bool decimal;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.numberWithOptions(decimal: decimal),
    decoration: InputDecoration(
      labelText: etiqueta,
      errorText: error,
      suffixText: sufijo,
      border: const OutlineInputBorder(),
    ),
  );
}
