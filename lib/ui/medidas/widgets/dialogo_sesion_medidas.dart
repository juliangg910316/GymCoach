/// Formulario de una sesión de medidas (spec 006, RF-10 a RF-14): fecha
/// hasta hoy y un campo por zona, validados con el dominio.
///
/// Ocupa la pantalla entera, con **Guardar** arriba (plan §10, D-7). Pide
/// aquí mismo la confirmación de sustituir y devuelve las medidas; guarda
/// la pantalla con su Cubit.
library;

import 'package:flutter/material.dart';

import '../../../domain/medidas_corporales.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/models/zona_medida.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/confirmar.dart';
import 'nombre_zona.dart';

/// Lo que devuelve el formulario: el día, las medidas en cm y lo escrito,
/// por si hay que volver a abrirlo tras un fallo (RF-21).
typedef SesionElegida = ({
  DateTime dia,
  Map<ZonaMedida, double> valoresCm,
  Map<ZonaMedida, String> textos,
});

/// Formulario de una sesión de medidas.
class DialogoSesionMedidas extends StatefulWidget {
  const DialogoSesionMedidas({
    required this.unidad,
    required this.hoy,
    required this.zonasOcupadas,
    this.dia,
    this.textos = const {},
    super.key,
  });

  final UnidadMedida unidad;
  final DateTime hoy;

  /// De las zonas dadas, las que ya tienen medida ese día (RF-14).
  final List<ZonaMedida> Function(DateTime dia, Iterable<ZonaMedida> zonas)
  zonasOcupadas;

  /// Fecha y textos con los que se vuelve a abrir tras un fallo.
  final DateTime? dia;
  final Map<ZonaMedida, String> textos;

  /// Muestra el formulario y devuelve la sesión, o `null` si se cierra.
  static Future<SesionElegida?> mostrar(
    BuildContext context,
    DialogoSesionMedidas dialogo,
  ) => showDialog<SesionElegida>(
    context: context,
    builder: (_) => Dialog.fullscreen(child: dialogo),
  );

  @override
  State<DialogoSesionMedidas> createState() => _DialogoSesionMedidasState();
}

class _DialogoSesionMedidasState extends State<DialogoSesionMedidas> {
  late DateTime _dia = widget.dia ?? widget.hoy;
  late final Map<ZonaMedida, TextEditingController> _campos = {
    for (final zona in ZonaMedida.values)
      zona: TextEditingController(text: widget.textos[zona] ?? ''),
  };
  Map<ZonaMedida, MedidaNoValida> _errores = const {};
  bool _ninguna = false;

  @override
  void dispose() {
    for (final c in _campos.values) {
      c.dispose();
    }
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

  void _mostrarErrores(
    Map<ZonaMedida, MedidaNoValida> errores, {
    bool ninguna = false,
  }) => setState(() {
    _errores = errores;
    _ninguna = ninguna;
  });

  Future<void> _guardar() async {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final textos = {
      for (final MapEntry(key: zona, value: c) in _campos.entries) zona: c.text,
    };
    switch (validarSesion(textos, widget.unidad)) {
      case SesionVacia():
        _mostrarErrores(const {}, ninguna: true);
      case SesionConErrores(:final errores):
        _mostrarErrores(errores);
      case SesionValida(:final valoresCm):
        _mostrarErrores(const {});
        final ocupadas = widget.zonasOcupadas(_dia, valoresCm.keys);
        if (ocupadas.isNotEmpty &&
            !await confirmar(
              context,
              pregunta: l10n.medidasSustituirPregunta(
                formatearFechaCorta(_dia, idioma),
                [for (final z in ocupadas) nombreZona(z, l10n)].join(', '),
              ),
              accion: l10n.pesoSustituir,
            )) {
          return;
        }
        if (!mounted) return;
        Navigator.of(
          context,
        ).pop<SesionElegida>((dia: _dia, valoresCm: valoresCm, textos: textos));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final colores = Theme.of(context).colorScheme;
    String? error(ZonaMedida zona) => switch (_errores[zona]) {
      final e? => l10n.medidasErrorRango(
        formatearNumero(e.min, idioma),
        formatearNumero(e.max, idioma),
        simboloMedida(widget.unidad),
      ),
      null => null,
    };
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.comunCancelar,
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(l10n.medidasAnadir),
        actions: [
          TextButton(onPressed: _guardar, child: Text(l10n.comunGuardar)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Dimens.margen),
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
          if (_ninguna)
            Padding(
              padding: const EdgeInsets.only(bottom: Dimens.separacion),
              child: Text(
                l10n.medidasNingunaEscrita,
                style: TextStyle(color: colores.error),
              ),
            ),
          for (final zona in ZonaMedida.values)
            Padding(
              padding: const EdgeInsets.only(top: Dimens.separacion),
              child: TextField(
                controller: _campos[zona],
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: zona == ZonaMedida.values.last
                    ? TextInputAction.done
                    : TextInputAction.next,
                onSubmitted: zona == ZonaMedida.values.last
                    ? (_) => _guardar()
                    : null,
                decoration: InputDecoration(
                  labelText: nombreZona(zona, l10n),
                  suffixText: simboloMedida(widget.unidad),
                  errorText: error(zona),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
