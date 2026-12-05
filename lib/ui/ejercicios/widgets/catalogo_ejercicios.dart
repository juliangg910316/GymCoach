/// Catálogo de ejercicios reutilizable: buscador, filtro por grupo y
/// lista agrupada. Lo usan la pestaña Ejercicios y el selector de
/// ejercicios de la rutina (spec 002, decisión D-9).
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/catalogo.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/grupo_muscular.dart';
import '../../../l10n/app_localizations.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../../core/ui/textos_dominio.dart';
import '../view_model/ejercicios_cubit.dart';
import '../view_model/ejercicios_state.dart';

/// Buscador, chips de grupo y lista del catálogo de un [EjerciciosCubit].
class CatalogoEjercicios extends StatefulWidget {
  const CatalogoEjercicios({
    required this.onEjercicio,
    this.tocarPredefinidos = false,
    super.key,
  });

  /// Se llama al tocar un ejercicio.
  final ValueChanged<Ejercicio> onEjercicio;

  /// Si los predefinidos se pueden tocar. En la pestaña Ejercicios no
  /// tienen acción (RF-12 de la spec 001); en el selector, sí.
  final bool tocarPredefinidos;

  @override
  State<CatalogoEjercicios> createState() => _CatalogoEjerciciosState();
}

class _CatalogoEjerciciosState extends State<CatalogoEjercicios> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Se repite al cambiar el idioma del móvil.
    context.read<EjerciciosCubit>().actualizarNombres(
      nombresPredefinidos(AppLocalizations.of(context)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<EjerciciosCubit>();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            Dimens.margen,
            Dimens.separacion,
            Dimens.margen,
            0,
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: l10n.ejerciciosBuscar,
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
            ),
            onChanged: cubit.buscar,
          ),
        ),
        const _FiltroGrupos(),
        Expanded(
          child: BlocBuilder<EjerciciosCubit, EjerciciosState>(
            builder: (context, state) => switch (state.status) {
              EjerciciosStatus.loading => const Center(
                child: CircularProgressIndicator(),
              ),
              EjerciciosStatus.error => EstadoError(onReintentar: cubit.cargar),
              EjerciciosStatus.ready when state.secciones.isEmpty =>
                EstadoVacio(
                  icono: Icons.search_off,
                  mensaje: l10n.ejerciciosSinResultados,
                ),
              EjerciciosStatus.ready => _ListaCatalogo(
                state.secciones,
                onEjercicio: widget.onEjercicio,
                tocarPredefinidos: widget.tocarPredefinidos,
              ),
            },
          ),
        ),
      ],
    );
  }
}

/// Chips para filtrar por grupo muscular (Todos + 8 grupos).
class _FiltroGrupos extends StatelessWidget {
  const _FiltroGrupos();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<EjerciciosCubit>();
    final grupo = context.select((EjerciciosCubit c) => c.state.grupo);
    return SizedBox(
      height: Dimens.zonaTactilMinima + Dimens.margen,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.margen,
          vertical: Dimens.separacion,
        ),
        children: [
          _Chip(
            texto: l10n.ejerciciosFiltroTodos,
            seleccionado: grupo == null,
            onSelected: () => cubit.filtrar(null),
          ),
          for (final g in GrupoMuscular.values)
            _Chip(
              texto: nombreGrupo(l10n, g),
              seleccionado: grupo == g,
              onSelected: () => cubit.filtrar(g),
            ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.texto,
    required this.seleccionado,
    required this.onSelected,
  });

  final String texto;
  final bool seleccionado;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: Dimens.separacion),
    child: ChoiceChip(
      label: Text(texto),
      selected: seleccionado,
      onSelected: (_) => onSelected(),
    ),
  );
}

/// Lista de secciones: cabecera del grupo y sus ejercicios.
class _ListaCatalogo extends StatelessWidget {
  const _ListaCatalogo(
    this.secciones, {
    required this.onEjercicio,
    required this.tocarPredefinidos,
  });

  final List<SeccionCatalogo> secciones;
  final ValueChanged<Ejercicio> onEjercicio;
  final bool tocarPredefinidos;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filas = <Widget>[
      for (final seccion in secciones) ...[
        _CabeceraGrupo(nombreGrupo(l10n, seccion.grupo)),
        for (final entrada in seccion.entradas)
          _FilaEjercicio(
            entrada,
            onEjercicio: onEjercicio,
            tocarPredefinidos: tocarPredefinidos,
          ),
      ],
    ];
    return ListView.builder(
      itemCount: filas.length,
      itemBuilder: (_, i) => filas[i],
    );
  }
}

class _CabeceraGrupo extends StatelessWidget {
  const _CabeceraGrupo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Dimens.margen,
        Dimens.margen,
        Dimens.margen,
        Dimens.separacion,
      ),
      child: Text(
        texto,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _FilaEjercicio extends StatelessWidget {
  const _FilaEjercicio(
    this.entrada, {
    required this.onEjercicio,
    required this.tocarPredefinidos,
  });

  final EntradaCatalogo entrada;
  final ValueChanged<Ejercicio> onEjercicio;
  final bool tocarPredefinidos;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final esPropio = entrada.ejercicio is Propio;
    return ListTile(
      title: Text(entrada.nombre),
      trailing: esPropio
          ? Chip(label: Text(l10n.ejerciciosEtiquetaPropio))
          : null,
      onTap: esPropio || tocarPredefinidos
          ? () => onEjercicio(entrada.ejercicio)
          : null,
    );
  }
}
