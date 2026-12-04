/// Formulario para crear, editar y borrar un ejercicio propio.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/grupo_muscular.dart';
import '../../../domain/validaciones_ejercicio.dart';
import '../../../l10n/app_localizations.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/textos_dominio.dart';
import '../view_model/ejercicio_form_cubit.dart';
import '../view_model/ejercicio_form_state.dart';

/// Pantalla completa del formulario. [id] es `null` al crear.
class EjercicioFormScreen extends StatelessWidget {
  const EjercicioFormScreen({required this.id, super.key});

  final int? id;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<EjercicioFormCubit>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          id == null
              ? l10n.ejercicioFormTituloNuevo
              : l10n.ejercicioFormTituloEditar,
        ),
      ),
      body: BlocConsumer<EjercicioFormCubit, EjercicioFormState>(
        listenWhen: (antes, ahora) =>
            antes.status != ahora.status || antes.fallo != ahora.fallo,
        listener: _avisar,
        buildWhen: (antes, ahora) =>
            antes.status == EjercicioFormStatus.cargando ||
            ahora.status == EjercicioFormStatus.error ||
            antes.status == EjercicioFormStatus.error,
        builder: (context, state) => switch (state.status) {
          EjercicioFormStatus.cargando => const Center(
            child: CircularProgressIndicator(),
          ),
          EjercicioFormStatus.error => EstadoError(
            onReintentar: () => cubit.cargar(id),
          ),
          _ => _Formulario(nombreInicial: state.nombre),
        },
      ),
    );
  }

  void _avisar(BuildContext context, EjercicioFormState state) {
    final l10n = AppLocalizations.of(context);
    switch (state) {
      case EjercicioFormState(
        status: EjercicioFormStatus.guardado || EjercicioFormStatus.borrado,
      ):
        Navigator.of(context).pop();
      case EjercicioFormState(fallo: final fallo?):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(switch (fallo) {
              FalloFormulario.guardar => l10n.comunErrorGuardar,
              FalloFormulario.borrar => l10n.comunErrorBorrar,
            }),
          ),
        );
      default:
        break;
    }
  }
}

/// Campos y botones del formulario.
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<EjercicioFormCubit>();
    final state = context.watch<EjercicioFormCubit>().state;
    final ocupado = state.status == EjercicioFormStatus.guardando;
    return ListView(
      padding: const EdgeInsets.all(Dimens.margen),
      children: [
        TextField(
          controller: _nombre,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: l10n.ejercicioFormNombre,
            errorText: switch (state.errorNombre) {
              ErrorNombre.vacio => l10n.ejercicioFormErrorNombreVacio,
              ErrorNombre.demasiadoLargo => l10n.ejercicioFormErrorNombreLargo,
              ErrorNombre.repetido => l10n.ejercicioFormErrorNombreRepetido,
              null => null,
            },
            border: const OutlineInputBorder(),
          ),
          onChanged: cubit.cambiarNombre,
        ),
        const SizedBox(height: Dimens.margen),
        DropdownButtonFormField<GrupoMuscular>(
          initialValue: state.grupo,
          decoration: InputDecoration(
            labelText: l10n.ejercicioFormGrupo,
            errorText: state.errorGrupo ? l10n.ejercicioFormErrorGrupo : null,
            border: const OutlineInputBorder(),
          ),
          items: [
            for (final g in GrupoMuscular.values)
              DropdownMenuItem(value: g, child: Text(nombreGrupo(l10n, g))),
          ],
          onChanged: (g) {
            if (g != null) cubit.cambiarGrupo(g);
          },
        ),
        const SizedBox(height: Dimens.margen * 2),
        FilledButton(
          onPressed: ocupado
              ? null
              : () => cubit.guardar(nombresPredefinidos(l10n)),
          child: Text(l10n.comunGuardar),
        ),
        if (state.id != null) ...[
          const SizedBox(height: Dimens.separacion),
          OutlinedButton(
            onPressed: ocupado ? null : () => _confirmarBorrado(state),
            child: Text(l10n.comunBorrar),
          ),
        ],
      ],
    );
  }

  Future<void> _confirmarBorrado(EjercicioFormState state) async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<EjercicioFormCubit>();
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.ejercicioBorrarTitulo(state.nombre.trim())),
        content: state.enUso ? Text(l10n.ejercicioBorrarAvisoEnUso) : null,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.comunCancelar),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.comunBorrar),
          ),
        ],
      ),
    );
    if (confirmado ?? false) await cubit.borrar();
  }
}
