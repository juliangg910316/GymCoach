/// Pantalla de ajustes (pestaña Ajustes): unidades de peso y medida, e
/// idioma de la app.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/idioma.dart';
import '../../../domain/models/unidades.dart';
import '../../../l10n/app_localizations.dart';
import '../../app/view_model/idioma_cubit.dart';
import '../../app/view_model/idioma_state.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../view_model/ajustes_cubit.dart';
import '../view_model/ajustes_state.dart';

/// Elección independiente de la unidad de peso (kg/lb) y de medida
/// (cm/in) (RF-27), y del idioma (RF-36).
class AjustesScreen extends StatelessWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<AjustesCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAjustes)),
      body: BlocListener<IdiomaCubit, IdiomaState>(
        listenWhen: (antes, ahora) => !antes.falloGuardar && ahora.falloGuardar,
        listener: (context, _) =>
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l10n.comunErrorGuardar))),
        child: BlocConsumer<AjustesCubit, AjustesState>(
          listenWhen: (antes, ahora) =>
              !antes.falloGuardar && ahora.falloGuardar,
          listener: (context, _) => ScaffoldMessenger.of(context)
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
                    onSelectionChanged: (s) =>
                        cubit.cambiarUnidadMedida(s.first),
                  ),
                ),
                const SizedBox(height: Dimens.margen),
                _Opcion(titulo: l10n.ajustesIdioma, selector: const _Idiomas()),
              ],
            ),
          },
        ),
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

/// Las 4 opciones de idioma (RF-36). Los nombres de los idiomas no se
/// traducen (plan §13, D-16).
class _Idiomas extends StatelessWidget {
  const _Idiomas();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = context.select((IdiomaCubit c) => c.state.idioma);
    return RadioGroup<Idioma>(
      groupValue: idioma,
      onChanged: (nuevo) {
        if (nuevo != null) context.read<IdiomaCubit>().cambiar(nuevo);
      },
      child: Column(
        children: [
          for (final (valor, nombre) in [
            (Idioma.sistema, l10n.ajustesIdiomaSistema),
            (Idioma.es, l10n.idiomaEspanol),
            (Idioma.pt, l10n.idiomaPortugues),
            (Idioma.en, l10n.idiomaIngles),
          ])
            RadioListTile<Idioma>(
              value: valor,
              title: Text(nombre),
              contentPadding: EdgeInsets.zero,
            ),
        ],
      ),
    );
  }
}
