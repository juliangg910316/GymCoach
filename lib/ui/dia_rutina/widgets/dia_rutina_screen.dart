/// Pantalla de un día de la rutina: nombre y ejercicios con sus objetivos
/// (RF-13 a RF-21).
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/rutina.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/validaciones_ejercicio.dart';
import '../../../l10n/app_localizations.dart';
import '../../../routing/route_names.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/textos_dominio.dart';
import '../view_model/dia_rutina_cubit.dart';
import '../view_model/dia_rutina_state.dart';
import 'dialogo_ejercicio_planificado.dart';

/// Edita el día ([semana], [diaSemana]). Los cambios se guardan con
/// Guardar; al volver con cambios pide confirmación (RF-21).
class DiaRutinaScreen extends StatelessWidget {
  const DiaRutinaScreen({
    required this.semana,
    required this.diaSemana,
    super.key,
  });

  final int semana;
  final int diaSemana;

  Future<void> _volver(BuildContext context, bool didPop) async {
    if (didPop) return;
    final l10n = AppLocalizations.of(context);
    final descartar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l10n.comunDescartarCambios),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.comunCancelar),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.comunDescartar),
          ),
        ],
      ),
    );
    if ((descartar ?? false) && context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<DiaRutinaCubit>();
    return BlocConsumer<DiaRutinaCubit, DiaRutinaState>(
      listenWhen: (antes, ahora) =>
          antes.status != ahora.status ||
          antes.falloGuardar != ahora.falloGuardar,
      listener: (context, state) {
        if (state.status == DiaRutinaStatus.guardado) {
          Navigator.of(context).pop();
        } else if (state.falloGuardar) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.comunErrorGuardar)));
        }
      },
      builder: (context, state) {
        final dia = nombreDiaSemana(l10n, diaSemana);
        return PopScope(
          canPop: !state.hayCambios,
          onPopInvokedWithResult: (didPop, _) => _volver(context, didPop),
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                state.tipo == TipoRutina.mensual
                    ? l10n.diaRutinaTitulo(dia, semana)
                    : dia,
              ),
            ),
            body: switch (state.status) {
              DiaRutinaStatus.cargando => const Center(
                child: CircularProgressIndicator(),
              ),
              DiaRutinaStatus.error => EstadoError(
                onReintentar: () =>
                    cubit.cargar(semana: semana, diaSemana: diaSemana),
              ),
              _ => _Contenido(nombreInicial: state.nombre),
            },
            bottomNavigationBar: switch (state.status) {
              DiaRutinaStatus.listo ||
              DiaRutinaStatus.guardando => _Botones(state: state),
              _ => null,
            },
          ),
        );
      },
    );
  }
}

/// Abre el diálogo para añadir ([indice] `null`) o editar un ejercicio.
Future<void> _abrirDialogo(
  BuildContext context,
  Ejercicio ejercicio, {
  EjercicioPlanificado? actual,
  int? indice,
}) async {
  final l10n = AppLocalizations.of(context);
  final idioma = Localizations.localeOf(context).languageCode;
  final cubit = context.read<DiaRutinaCubit>();
  final unidad = cubit.state.unidadPeso;
  final pesoKg = actual?.pesoObjetivoKg;
  final datos = await DialogoEjercicioPlanificado.mostrar(
    context,
    DialogoEjercicioPlanificado(
      titulo: nombreEjercicio(l10n, ejercicio),
      simboloPeso: switch (unidad) {
        UnidadPeso.kg => l10n.unidadKg,
        UnidadPeso.lb => l10n.unidadLb,
      },
      validar: cubit.validarEjercicio,
      series: '${actual?.series ?? 3}',
      reps: '${actual?.repsObjetivo ?? 10}',
      peso: pesoKg == null ? '' : formatearPesoEditable(pesoKg, unidad, idioma),
    ),
  );
  if (datos == null) return;
  if (indice == null) {
    cubit.anadir(ejercicio, datos);
  } else {
    cubit.editar(indice, datos);
  }
}

/// Campo del nombre y lista reordenable de ejercicios.
class _Contenido extends StatefulWidget {
  const _Contenido({required this.nombreInicial});

  final String nombreInicial;

  @override
  State<_Contenido> createState() => _ContenidoState();
}

class _ContenidoState extends State<_Contenido> {
  late final _nombre = TextEditingController(text: widget.nombreInicial);

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<DiaRutinaCubit>();
    final state = context.watch<DiaRutinaCubit>().state;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(Dimens.margen),
          child: TextField(
            controller: _nombre,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l10n.diaRutinaNombre,
              errorText: state.errorNombre == ErrorNombre.demasiadoLargo
                  ? l10n.ejercicioFormErrorNombreLargo
                  : null,
              border: const OutlineInputBorder(),
            ),
            onChanged: cubit.cambiarNombre,
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            itemCount: state.ejercicios.length,
            onReorderItem: cubit.mover,
            // Las acciones se preparan aquí: al arrastrar, la fila se
            // dibuja en el Overlay, fuera del BlocProvider de la ruta.
            itemBuilder: (_, i) => _FilaEjercicio(
              key: ValueKey(i),
              planificado: state.ejercicios[i],
              unidad: state.unidadPeso,
              onQuitar: () => cubit.quitar(i),
              onEditar: () => _abrirDialogo(
                context,
                state.ejercicios[i].ejercicio,
                actual: state.ejercicios[i],
                indice: i,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Un ejercicio: nombre, resumen "{series} × {reps} · {peso}" y quitar.
///
/// No lee el Cubit: mientras se arrastra se dibuja en el Overlay, fuera
/// del `BlocProvider` de la ruta.
class _FilaEjercicio extends StatelessWidget {
  const _FilaEjercicio({
    required this.planificado,
    required this.unidad,
    required this.onQuitar,
    required this.onEditar,
    super.key,
  });

  final EjercicioPlanificado planificado;
  final UnidadPeso unidad;
  final VoidCallback onQuitar;
  final VoidCallback onEditar;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final EjercicioPlanificado(:series, :repsObjetivo, :pesoObjetivoKg) =
        planificado;
    return ListTile(
      title: Text(nombreEjercicio(l10n, planificado.ejercicio)),
      subtitle: Text(
        pesoObjetivoKg == null
            ? l10n.diaRutinaResumen(series, repsObjetivo)
            : l10n.diaRutinaResumenConPeso(
                series,
                repsObjetivo,
                formatearPeso(pesoObjetivoKg, unidad, idioma),
              ),
      ),
      trailing: IconButton(
        tooltip: l10n.diaRutinaQuitar,
        icon: const Icon(Icons.delete_outline),
        onPressed: onQuitar,
      ),
      onTap: onEditar,
    );
  }
}

/// Añadir ejercicio (desactivado con 20) y Guardar.
class _Botones extends StatelessWidget {
  const _Botones({required this.state});

  final DiaRutinaState state;

  Future<void> _anadir(BuildContext context) async {
    final ejercicio = await Navigator.of(context)
        .pushNamed<Ejercicio>(RouteNames.selectorEjercicio);
    if (ejercicio != null && context.mounted) {
      await _abrirDialogo(context, ejercicio);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<DiaRutinaCubit>();
    final ocupado = state.status == DiaRutinaStatus.guardando;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.margen),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: state.puedeAnadir && !ocupado
                    ? () => _anadir(context)
                    : null,
                icon: const Icon(Icons.add),
                label: Text(l10n.diaRutinaAnadir),
              ),
            ),
            const SizedBox(width: Dimens.separacion),
            Expanded(
              child: FilledButton(
                onPressed: ocupado ? null : cubit.guardar,
                child: Text(l10n.comunGuardar),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
