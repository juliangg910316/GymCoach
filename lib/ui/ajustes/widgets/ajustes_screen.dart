/// Pantalla de ajustes (pestaña Ajustes): unidades de peso y medida.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/unidades.dart';
import '../../../l10n/app_localizations.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../view_model/ajustes_cubit.dart';
import '../view_model/ajustes_state.dart';

/// Elección independiente de la unidad de peso (kg/lb) y de medida
/// (cm/in) (RF-27).
class AjustesScreen extends StatelessWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<AjustesCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAjustes)),
      body: BlocConsumer<AjustesCubit, AjustesState>(
        listenWhen: (antes, ahora) => !antes.falloGuardar && ahora.falloGuardar,
        listener: (context, _) =>
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l10n.comunErrorGuardar))),
        builder: (context, state) => switch (state.status) {
          AjustesStatus.loading => const Center(
            child: CircularProgressIndicator(),
          ),
          AjustesStatus.error => EstadoError(onReintentar: cubit.cargar),
          AjustesStatus.ready => ListView(
            padding: const EdgeInsets.all(Dimens.margen),
            children: [
              _Opcion(
                titulo: l10n.ajustesUnidadPeso,
                selector: SegmentedButton<UnidadPeso>(
                  segments: [
                    ButtonSegment(
                      value: UnidadPeso.kg,
                      label: Text(l10n.unidadKg),
                    ),
                    ButtonSegment(
                      value: UnidadPeso.lb,
                      label: Text(l10n.unidadLb),
                    ),
                  ],
                  selected: {state.preferencias.unidadPeso},
                  onSelectionChanged: (s) => cubit.cambiarUnidadPeso(s.first),
                ),
              ),
              const SizedBox(height: Dimens.margen),
              _Opcion(
                titulo: l10n.ajustesUnidadMedida,
                selector: SegmentedButton<UnidadMedida>(
                  segments: [
                    ButtonSegment(
                      value: UnidadMedida.cm,
                      label: Text(l10n.unidadCm),
                    ),
                    ButtonSegment(
                      value: UnidadMedida.inch,
                      label: Text(l10n.unidadIn),
                    ),
                  ],
                  selected: {state.preferencias.unidadMedida},
                  onSelectionChanged: (s) => cubit.cambiarUnidadMedida(s.first),
                ),
              ),
            ],
          ),
        },
      ),
    );
  }
}

/// Título de un ajuste con su selector debajo.
class _Opcion extends StatelessWidget {
  const _Opcion({required this.titulo, required this.selector});

  final String titulo;
  final Widget selector;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(titulo, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: Dimens.separacion),
      selector,
    ],
  );
}
