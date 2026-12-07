/// Pestaña Peso de la pantalla Cuerpo (spec 005; spec 006, RF-3): resumen
/// con el peso actual, los cambios y el objetivo; periodo y gráfica; lista
/// de registros. Abre los diálogos de peso y de objetivo y guarda con el
/// Cubit.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/registro_peso.dart';
import '../../../domain/peso_corporal.dart';
import '../../../domain/unidades.dart' show desdeKg;
import '../../../l10n/app_localizations.dart';
import '../../../utils/formatters.dart';
import '../../core/themes/dimens.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../../core/ui/grafica_serie.dart';
import '../../core/ui/selector_periodo.dart';
import '../view_model/peso_cubit.dart';
import '../view_model/peso_state.dart';
import 'dialogo_objetivo.dart';
import 'dialogo_peso.dart';

/// Pestaña Peso de la pantalla Cuerpo (spec 005, RF-2 a RF-22; spec 006,
/// RF-3). El botón **Añadir peso** y el menú del objetivo están en la
/// pantalla Cuerpo, que llama a [editarPeso] y [editarObjetivo].
class PesoPestana extends StatelessWidget {
  const PesoPestana({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    return BlocBuilder<PesoCubit, PesoState>(
      builder: (context, state) => switch (state) {
        PesoState(status: PesoStatus.cargando) => const Center(
          child: CircularProgressIndicator(),
        ),
        PesoState(status: PesoStatus.error) => EstadoError(
          onReintentar: context.read<PesoCubit>().cargar,
        ),
        PesoState(registros: []) => _Vacio(state: state),
        _ => ListView(
          padding: const EdgeInsets.fromLTRB(
            Dimens.margen,
            Dimens.margen,
            Dimens.margen,
            // Espacio para el botón flotante.
            96,
          ),
          children: [
            _Resumen(state: state),
            const SizedBox(height: Dimens.margen),
            SelectorPeriodo(
              periodo: state.periodo,
              onCambiar: context.read<PesoCubit>().cambiarPeriodo,
            ),
            const SizedBox(height: Dimens.margen),
            if (state.delPeriodo.length >= 2)
              GraficaSerie(
                puntos: [
                  for (final r in state.delPeriodo)
                    (dia: r.dia, valor: desdeKg(r.pesoKg, state.unidad)),
                ],
                formatear: (valor) =>
                    formatearPesoEnUnidad(valor, state.unidad, idioma),
                objetivo: switch (state.objetivoKg) {
                  final kg? => desdeKg(kg, state.unidad),
                  null => null,
                },
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Dimens.margen),
                child: Text(
                  l10n.pesoGraficaSinDatos,
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: Dimens.margen),
            _Lista(state: state),
          ],
        ),
      },
    );
  }
}

/// Abre el diálogo de peso (para añadir, o para editar [original]) y
/// guarda o borra con el Cubit. Si falla, avisa y vuelve a abrir el diálogo
/// con lo escrito (RF-22; plan §10, D-3).
Future<void> editarPeso(
  BuildContext context, {
  RegistroPeso? original,
  DateTime? dia,
  String? texto,
}) async {
  final cubit = context.read<PesoCubit>();
  final state = cubit.state;
  final hoy = state.hoy;
  if (hoy == null) return;
  final accion = await DialogoPeso.mostrar(
    context,
    DialogoPeso(
      unidad: state.unidad,
      hoy: hoy,
      original: original,
      dia: dia,
      texto: texto,
      diaOcupado: (d) =>
          hayRegistroEn(state.registros, d, excepto: original?.dia),
    ),
  );
  if (!context.mounted || cubit.isClosed) return;
  switch (accion) {
    case null:
      return;
    case GuardarPeso(:final registro, texto: final escrito):
      if (await cubit.guardar(registro, sustituye: original?.dia)) return;
      if (!context.mounted) return;
      _avisarErrorGuardar(context);
      await editarPeso(
        context,
        original: original,
        dia: registro.dia,
        texto: escrito,
      );
    case BorrarPeso():
      if (original == null || await cubit.borrar(original.dia)) return;
      if (!context.mounted) return;
      _avisarErrorGuardar(context);
      await editarPeso(context, original: original);
  }
}

/// Abre el diálogo del objetivo y lo guarda (o lo quita) con el Cubit. Si
/// falla, avisa y lo vuelve a abrir con lo escrito (RF-17, RF-18, RF-22).
Future<void> editarObjetivo(BuildContext context, {String? texto}) async {
  final cubit = context.read<PesoCubit>();
  final elegido = await DialogoObjetivo.mostrar(
    context,
    DialogoObjetivo(
      unidad: cubit.state.unidad,
      objetivoKg: cubit.state.objetivoKg,
      texto: texto,
    ),
  );
  if (elegido == null || !context.mounted || cubit.isClosed) return;
  if (await cubit.guardarObjetivo(elegido.kg)) return;
  if (!context.mounted) return;
  _avisarErrorGuardar(context);
  await editarObjetivo(context, texto: elegido.texto);
}

void _avisarErrorGuardar(BuildContext context) => ScaffoldMessenger.of(context)
    .showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).comunErrorGuardar)),
    );

/// Sin registros: mensaje y, si hay, el objetivo (RF-20).
class _Vacio extends StatelessWidget {
  const _Vacio({required this.state});

  final PesoState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final objetivo = state.objetivoKg;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        EstadoVacio(icono: Icons.monitor_weight, mensaje: l10n.pesoVacio),
        if (objetivo != null)
          Text(
            l10n.pesoObjetivoActual(
              formatearPeso(objetivo, state.unidad, idioma),
            ),
          ),
      ],
    );
  }
}

/// Peso actual, cambios a 7 y 30 días y distancia al objetivo (RF-2, RF-3).
class _Resumen extends StatelessWidget {
  const _Resumen({required this.state});

  final PesoState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    final textos = Theme.of(context).textTheme;
    final (actual, unidad) = (state.actual, state.unidad);
    if (actual == null) return const SizedBox.shrink();
    String cambio(double kg) => formatearCambioPeso(kg, unidad, idioma);
    final (cambio7, cambio30, distancia, objetivo) = (
      state.cambio7,
      state.cambio30,
      state.distancia,
      state.objetivoKg,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.margen),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.pesoActual(
                formatearPeso(actual.pesoKg, unidad, idioma),
                formatearFechaCorta(actual.dia, idioma),
              ),
              style: textos.headlineSmall,
            ),
            if (cambio7 != null || cambio30 != null)
              Wrap(
                spacing: Dimens.margen,
                children: [
                  if (cambio7 != null) Text(l10n.pesoCambio7(cambio(cambio7))),
                  if (cambio30 != null)
                    Text(l10n.pesoCambio30(cambio(cambio30))),
                ],
              ),
            if ((distancia, objetivo) case (final d?, final objetivo?))
              Padding(
                padding: const EdgeInsets.only(top: Dimens.separacion),
                child: Text(
                  d.alcanzado
                      ? l10n.pesoObjetivoAlcanzado
                      : l10n.pesoDistanciaObjetivo(
                          formatearPesoEnUnidad(d.distancia, unidad, idioma),
                          formatearPeso(objetivo, unidad, idioma),
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Registros del más reciente al más antiguo con la diferencia (RF-9).
class _Lista extends StatelessWidget {
  const _Lista({required this.state});

  final PesoState state;

  @override
  Widget build(BuildContext context) {
    final idioma = Localizations.localeOf(context).languageCode;
    final gris = Theme.of(context).colorScheme.outline;
    return Column(
      children: [
        for (final (:registro, :diferenciaKg) in state.lista)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(formatearFechaCorta(registro.dia, idioma)),
            subtitle: diferenciaKg == null
                ? null
                : Text(
                    formatearCambioPeso(diferenciaKg, state.unidad, idioma),
                    style: TextStyle(color: gris),
                  ),
            trailing: Text(
              formatearPeso(registro.pesoKg, state.unidad, idioma),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            onTap: () => editarPeso(context, original: registro),
          ),
      ],
    );
  }
}
