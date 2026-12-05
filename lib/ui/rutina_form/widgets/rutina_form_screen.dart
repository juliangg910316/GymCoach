/// Formulario para crear una rutina o editar la actual (RF-7 a RF-12).
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/validaciones_ejercicio.dart';
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/textos_dominio.dart';
import '../view_model/rutina_form_cubit.dart';
import '../view_model/rutina_form_state.dart';

/// Pantalla completa del formulario. Con [editar], el tipo es fijo.
class RutinaFormScreen extends StatelessWidget {
  const RutinaFormScreen({required this.editar, super.key});

  final bool editar;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<RutinaFormCubit>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          editar ? l10n.rutinaFormTituloEditar : l10n.rutinaFormTituloNueva,
        ),
      ),
      body: BlocConsumer<RutinaFormCubit, RutinaFormState>(
        listenWhen: (antes, ahora) =>
            antes.status != ahora.status ||
            antes.falloGuardar != ahora.falloGuardar,
        listener: (context, state) {
          if (state.status == RutinaFormStatus.guardado) {
            Navigator.of(context).pop();
          } else if (state.falloGuardar) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l10n.comunErrorGuardar)));
          }
        },
        buildWhen: (antes, ahora) =>
            antes.status == RutinaFormStatus.cargando ||
            ahora.status == RutinaFormStatus.error ||
            antes.status == RutinaFormStatus.error,
        builder: (context, state) => switch (state.status) {
          RutinaFormStatus.cargando => const Center(
            child: CircularProgressIndicator(),
          ),
          RutinaFormStatus.error => EstadoError(
            onReintentar: () => cubit.cargar(editar: editar),
          ),
          _ => _Formulario(nombreInicial: state.nombre),
        },
      ),
    );
  }
}

/// Campos Nombre, Tipo y Fecha de inicio, y el botón Guardar.
class _Formulario extends StatefulWidget {
  const _Formulario({required this.nombreInicial});

  final String nombreInicial;

  @override
  State<_Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<_Formulario> {
  late final _nombre = TextEditingController(text: widget.nombreInicial);

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  /// Selector de fecha: solo lunes, hasta el de la semana siguiente (RF-8).
  Future<void> _elegirFecha(RutinaFormState state) async {
    final cubit = context.read<RutinaFormCubit>();
    final (fecha, ultimo) = (state.fechaInicio, state.ultimoLunes);
    if (fecha == null || ultimo == null) return;
    final elegida = await showDatePicker(
      context: context,
      initialDate: fecha,
      firstDate: DateTime(2000),
      lastDate: ultimo,
      selectableDayPredicate: (dia) => dia.weekday == DateTime.monday,
    );
    if (elegida != null) cubit.cambiarFechaInicio(elegida);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final cubit = context.read<RutinaFormCubit>();
    final state = context.watch<RutinaFormCubit>().state;
    final ocupado = state.status == RutinaFormStatus.guardando;
    final fecha = state.fechaInicio;
    return ListView(
      padding: const EdgeInsets.all(Dimens.margen),
      children: [
        TextField(
          controller: _nombre,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: l10n.rutinaFormNombre,
            errorText: switch (state.errorNombre) {
              ErrorNombre.vacio => l10n.ejercicioFormErrorNombreVacio,
              ErrorNombre.demasiadoLargo => l10n.ejercicioFormErrorNombreLargo,
              ErrorNombre.repetido || null => null,
            },
            border: const OutlineInputBorder(),
          ),
          onChanged: cubit.cambiarNombre,
        ),
        const SizedBox(height: Dimens.margen),
        Text(
          l10n.rutinaFormTipo,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: Dimens.separacion),
        SegmentedButton<TipoRutina>(
          segments: [
            for (final tipo in TipoRutina.values)
              ButtonSegment(
                value: tipo,
                label: Text(nombreTipoRutina(l10n, tipo)),
              ),
          ],
          selected: {state.tipo},
          onSelectionChanged: state.editar
              ? null
              : (tipos) => cubit.cambiarTipo(tipos.first),
        ),
        const SizedBox(height: Dimens.margen),
        InkWell(
          onTap: ocupado ? null : () => _elegirFecha(state),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.rutinaFormFechaInicio,
              suffixIcon: const Icon(Icons.calendar_today),
              border: const OutlineInputBorder(),
            ),
            child: Text(fecha == null ? '' : formatearFecha(fecha, idioma)),
          ),
        ),
        const SizedBox(height: Dimens.margen * 2),
        FilledButton(
          onPressed: ocupado ? null : cubit.guardar,
          child: Text(l10n.comunGuardar),
        ),
      ],
    );
  }
}
