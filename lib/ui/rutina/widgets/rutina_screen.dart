/// Pestaña Rutina: la rutina con su semana y sus 7 días (spec 002).
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/copiar_semana.dart';
import '../../../domain/models/rutina.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../l10n/app_localizations.dart';
import '../../../routing/route_names.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../../core/ui/textos_dominio.dart';
import '../view_model/rutina_cubit.dart';
import '../view_model/rutina_state.dart';

/// Opciones del menú de la rutina.
enum _Opcion { editar, nueva, borrar }

/// Pestaña Rutina (RF-2 a RF-6, RF-11 y RF-22 a RF-25). Los diálogos de
/// confirmación viven aquí; el Cubit solo ejecuta las acciones.
class RutinaScreen extends StatelessWidget {
  const RutinaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<RutinaCubit>();
    return BlocConsumer<RutinaCubit, RutinaState>(
      listenWhen: (antes, ahora) =>
          ahora.fallo != null && antes.fallo != ahora.fallo,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(switch (state.fallo) {
              FalloRutina.copiar => l10n.rutinaErrorCopiar,
              _ => l10n.comunErrorBorrar,
            }),
          ),
        );
      },
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: Text(l10n.navRutina),
          actions: [
            if (state.rutina case final rutina?
                when state.status == RutinaStatus.listo)
              _Menu(rutina: rutina),
          ],
        ),
        body: switch (state) {
          RutinaState(status: RutinaStatus.cargando) => const Center(
            child: CircularProgressIndicator(),
          ),
          RutinaState(status: RutinaStatus.error) => EstadoError(
            onReintentar: cubit.cargar,
          ),
          RutinaState(rutina: null) => const _SinRutina(),
          RutinaState(rutina: final rutina?) => _VistaRutina(
            rutina: rutina,
            state: state,
          ),
        },
      ),
    );
  }
}

/// Abre el formulario de rutina y recarga la pestaña al volver.
Future<void> _abrirFormulario(BuildContext context, {required bool editar}) =>
    _volverYRecargar(
      context,
      Navigator.of(context).pushNamed(RouteNames.rutinaForm, arguments: editar),
    );

Future<void> _volverYRecargar(BuildContext context, Future<Object?> ruta) {
  final cubit = context.read<RutinaCubit>();
  return ruta.then((_) => cubit.isClosed ? null : cubit.cargar());
}

/// Diálogo de confirmación; devuelve `true` si el usuario acepta.
Future<bool> _confirmar(
  BuildContext context, {
  required String mensaje,
  required String aceptar,
}) async {
  final l10n = AppLocalizations.of(context);
  final respuesta = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.comunCancelar),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(aceptar),
        ),
      ],
    ),
  );
  return respuesta ?? false;
}

/// Estado sin rutina (RF-2).
class _SinRutina extends StatelessWidget {
  const _SinRutina();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          EstadoVacio(icono: Icons.event_note, mensaje: l10n.rutinaSinRutina),
          FilledButton.icon(
            onPressed: () => _abrirFormulario(context, editar: false),
            icon: const Icon(Icons.add),
            label: Text(l10n.rutinaCrear),
          ),
        ],
      ),
    );
  }
}

/// Menú Editar / Nueva / Borrar (RF-11, RF-24, RF-25).
class _Menu extends StatelessWidget {
  const _Menu({required this.rutina});

  final Rutina rutina;

  Future<void> _elegir(BuildContext context, _Opcion opcion) async {
    final l10n = AppLocalizations.of(context);
    switch (opcion) {
      case _Opcion.editar:
        await _abrirFormulario(context, editar: true);
      case _Opcion.nueva:
        final si = await _confirmar(
          context,
          mensaje: l10n.rutinaConfirmarNueva(rutina.nombre),
          aceptar: l10n.comunAceptar,
        );
        if (si && context.mounted) {
          await _abrirFormulario(context, editar: false);
        }
      case _Opcion.borrar:
        final cubit = context.read<RutinaCubit>();
        final si = await _confirmar(
          context,
          mensaje: l10n.rutinaConfirmarBorrar(rutina.nombre),
          aceptar: l10n.comunBorrar,
        );
        if (si) await cubit.borrar();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopupMenuButton<_Opcion>(
      icon: const Icon(Icons.more_vert),
      onSelected: (opcion) => _elegir(context, opcion),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _Opcion.editar,
          child: Text(l10n.rutinaMenuEditar),
        ),
        PopupMenuItem(value: _Opcion.nueva, child: Text(l10n.rutinaMenuNueva)),
        PopupMenuItem(
          value: _Opcion.borrar,
          child: Text(l10n.rutinaMenuBorrar),
        ),
      ],
    );
  }
}

/// Cabecera, selector de semana, copiar y los 7 días (RF-3 a RF-6, RF-22).
class _VistaRutina extends StatelessWidget {
  const _VistaRutina({required this.rutina, required this.state});

  final Rutina rutina;
  final RutinaState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final semana = state.semanaElegida;
    final mensual = rutina.tipo == TipoRutina.mensual;
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: Dimens.separacion),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimens.margen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(rutina.nombre, style: theme.textTheme.titleLarge),
              Text(
                nombreTipoRutina(l10n, rutina.tipo),
                style: theme.textTheme.bodyMedium,
              ),
              if (!state.haEmpezado)
                Padding(
                  padding: const EdgeInsets.only(top: Dimens.separacion),
                  child: Text(
                    l10n.rutinaEmpieza(
                      formatearFechaLarga(rutina.fechaInicio, idioma),
                    ),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (mensual) ...[
          _SelectorSemana(
            semanas: rutina.tipo.semanas,
            elegida: semana,
            semanaHoy: state.semanaHoy,
          ),
          if (semana > 1) _BotonCopiar(rutina: rutina, semana: semana),
        ],
        const SizedBox(height: Dimens.separacion),
        for (var dia = DateTime.monday; dia <= DateTime.sunday; dia++)
          _FilaDia(
            dia: rutina.dia(semana, dia),
            esHoy: semana == state.semanaHoy && dia == state.diaHoy,
          ),
      ],
    );
  }
}

/// Chips de las semanas 1 a 4; la de hoy lleva icono y texto (RF-4, RF-5).
class _SelectorSemana extends StatelessWidget {
  const _SelectorSemana({
    required this.semanas,
    required this.elegida,
    required this.semanaHoy,
  });

  final int semanas;
  final int elegida;
  final int? semanaHoy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<RutinaCubit>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Dimens.margen,
        Dimens.margen,
        Dimens.margen,
        0,
      ),
      child: Wrap(
        spacing: Dimens.separacion,
        runSpacing: Dimens.separacion,
        children: [
          for (var n = 1; n <= semanas; n++)
            ChoiceChip(
              avatar: n == semanaHoy ? const Icon(Icons.today) : null,
              label: Text(
                n == semanaHoy
                    ? '${l10n.rutinaSemana(n)} · ${l10n.rutinaHoy}'
                    : l10n.rutinaSemana(n),
              ),
              selected: n == elegida,
              onSelected: (_) => cubit.elegirSemana(n),
            ),
        ],
      ),
    );
  }
}

/// Copiar la semana anterior (RF-22, RF-23).
class _BotonCopiar extends StatelessWidget {
  const _BotonCopiar({required this.rutina, required this.semana});

  final Rutina rutina;
  final int semana;

  Future<void> _copiar(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<RutinaCubit>();
    if (semanaTieneEntrenamiento(rutina.dias, semana)) {
      final si = await _confirmar(
        context,
        mensaje: l10n.rutinaConfirmarCopia(semana),
        aceptar: l10n.comunAceptar,
      );
      if (!si) return;
    }
    await cubit.copiarSemanaAnterior();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final activo = semanaTieneEntrenamiento(rutina.dias, semana - 1);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Dimens.margen,
        Dimens.separacion,
        Dimens.margen,
        0,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton.icon(
          onPressed: activo ? () => _copiar(context) : null,
          icon: const Icon(Icons.content_copy),
          label: Text(l10n.rutinaCopiarSemana),
        ),
      ),
    );
  }
}

/// Un día: nombre del día, nombre propio o Descanso y nº de ejercicios.
class _FilaDia extends StatelessWidget {
  const _FilaDia({required this.dia, required this.esHoy});

  final DiaRutina dia;
  final bool esHoy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final numero = l10n.rutinaNumEjercicios(dia.ejercicios.length);
    return ListTile(
      selected: esHoy,
      leading: Icon(
        dia.esDescanso ? Icons.bedtime_outlined : Icons.fitness_center,
      ),
      title: Text(nombreDiaSemana(l10n, dia.diaSemana)),
      subtitle: Text(switch (dia) {
        DiaRutina(esDescanso: true) => l10n.rutinaDescanso,
        DiaRutina(nombre: final nombre?) => '$nombre · $numero',
        _ => numero,
      }),
      // Abre la pantalla del día y recarga la pestaña al volver.
      onTap: () => _volverYRecargar(
        context,
        Navigator.of(context).pushNamed(
          RouteNames.diaRutina,
          arguments: (semana: dia.semana, diaSemana: dia.diaSemana),
        ),
      ),
      trailing: esHoy
          ? Text(
              l10n.rutinaHoy,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            )
          : null,
    );
  }
}
