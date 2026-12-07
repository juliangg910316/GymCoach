/// Detalle de una zona de medidas (spec 006, RF-7 a RF-9 y RF-15 a RF-17):
/// periodo, gráfica e historial. Al tocar una medida se edita o se borra.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/medidas_corporales.dart';
import '../../../domain/models/medida.dart';
import '../../../domain/unidades.dart' show desdeCm;
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/grafica_serie.dart';
import '../../core/ui/selector_periodo.dart';
import '../../medidas/widgets/nombre_zona.dart';
import '../view_model/zona_medida_cubit.dart';
import '../view_model/zona_medida_state.dart';
import 'dialogo_medida.dart';

/// Pantalla del detalle de una zona.
class ZonaMedidaScreen extends StatelessWidget {
  const ZonaMedidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocConsumer<ZonaMedidaCubit, ZonaMedidaState>(
      // Sin medidas (se borró la última): se cierra (RF-17, D-10).
      listenWhen: (antes, ahora) =>
          antes.status != ahora.status &&
          ahora.status == ZonaMedidaStatus.sinMedidas,
      listener: (context, _) => Navigator.of(context).maybePop(),
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: switch (state.zona) {
            final zona? => Text(nombreZona(zona, l10n)),
            null => null,
          },
        ),
        body: switch (state) {
          ZonaMedidaState(status: ZonaMedidaStatus.error, :final zona?) =>
            EstadoError(
              onReintentar: () => context.read<ZonaMedidaCubit>().cargar(zona),
            ),
          ZonaMedidaState(status: ZonaMedidaStatus.listo) => _Contenido(
            state: state,
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}

/// Periodo, gráfica (o mensaje) e historial (RF-7 a RF-9).
class _Contenido extends StatelessWidget {
  const _Contenido({required this.state});

  final ZonaMedidaState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    return ListView(
      padding: const EdgeInsets.all(Dimens.margen),
      children: [
        SelectorPeriodo(
          periodo: state.periodo,
          onCambiar: context.read<ZonaMedidaCubit>().cambiarPeriodo,
        ),
        const SizedBox(height: Dimens.margen),
        if (state.delPeriodo.length >= 2)
          GraficaSerie(
            puntos: [
              for (final m in state.delPeriodo)
                (dia: m.dia, valor: desdeCm(m.valorCm, state.unidad)),
            ],
            formatear: (valor) =>
                formatearMedidaEnUnidad(valor, state.unidad, idioma),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimens.margen),
            child: Text(
              l10n.medidasGraficaSinDatos,
              textAlign: TextAlign.center,
            ),
          ),
        const SizedBox(height: Dimens.margen),
        _Historial(state: state),
      ],
    );
  }
}

/// Historial de la zona, de la más reciente a la más antigua (RF-9).
class _Historial extends StatelessWidget {
  const _Historial({required this.state});

  final ZonaMedidaState state;

  @override
  Widget build(BuildContext context) {
    final idioma = Localizations.localeOf(context).languageCode;
    final gris = Theme.of(context).colorScheme.outline;
    return Column(
      children: [
        for (final (:medida, :diferenciaCm) in state.historial)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(formatearFechaCorta(medida.dia, idioma)),
            subtitle: diferenciaCm == null
                ? null
                : Text(
                    formatearCambioMedida(diferenciaCm, state.unidad, idioma),
                    style: TextStyle(color: gris),
                  ),
            trailing: Text(
              formatearMedida(medida.valorCm, state.unidad, idioma),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            onTap: () => editarMedida(context, original: medida),
          ),
      ],
    );
  }
}

/// Abre el diálogo de [original] y guarda o borra con el Cubit. Si falla,
/// avisa y lo vuelve a abrir con lo escrito (RF-15, RF-16, RF-21).
Future<void> editarMedida(
  BuildContext context, {
  required Medida original,
  DateTime? dia,
  String? texto,
}) async {
  final cubit = context.read<ZonaMedidaCubit>();
  final state = cubit.state;
  final hoy = state.hoy;
  if (hoy == null) return;
  final accion = await DialogoMedida.mostrar(
    context,
    DialogoMedida(
      unidad: state.unidad,
      hoy: hoy,
      original: original,
      dia: dia,
      texto: texto,
      diaOcupado: (d) => zonasOcupadas(state.medidas, d, [
        original.zona,
      ], excepto: original.dia).isNotEmpty,
    ),
  );
  if (!context.mounted || cubit.isClosed) return;
  switch (accion) {
    case null:
      return;
    case GuardarMedida(:final medida, texto: final escrito):
      if (await cubit.guardar(medida, sustituye: original.dia)) return;
      if (!context.mounted) return;
      _avisarErrorGuardar(context);
      await editarMedida(
        context,
        original: original,
        dia: medida.dia,
        texto: escrito,
      );
    case BorrarMedida():
      if (await cubit.borrar(original.dia)) return;
      if (!context.mounted) return;
      _avisarErrorGuardar(context);
      await editarMedida(context, original: original);
  }
}

void _avisarErrorGuardar(BuildContext context) => ScaffoldMessenger.of(context)
    .showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).comunErrorGuardar)),
    );
