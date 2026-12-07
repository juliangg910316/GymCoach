/// Pestaña Medidas de la pantalla Cuerpo (spec 006): lista de zonas con su
/// última medida y sus cambios, estado vacío y error.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/medidas_corporales.dart';
import '../../../domain/models/zona_medida.dart';
import '../../../l10n/app_localizations.dart';
import '../../../routing/route_names.dart';
import '../../../utils/formatters.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../view_model/medidas_cubit.dart';
import '../view_model/medidas_state.dart';
import 'dialogo_sesion_medidas.dart';
import 'nombre_zona.dart';

/// Pestaña Medidas (RF-5, RF-6, RF-19, RF-20). El botón **Añadir medidas**
/// está en la pantalla Cuerpo.
class MedidasPestana extends StatelessWidget {
  const MedidasPestana({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<MedidasCubit, MedidasState>(
      builder: (context, state) => switch (state) {
        MedidasState(status: MedidasStatus.cargando) => const Center(
          child: CircularProgressIndicator(),
        ),
        MedidasState(status: MedidasStatus.error) => EstadoError(
          onReintentar: context.read<MedidasCubit>().cargar,
        ),
        MedidasState(medidas: []) => EstadoVacio(
          icono: Icons.straighten,
          mensaje: l10n.medidasVacio,
        ),
        _ => _Lista(state: state),
      },
    );
  }
}

/// Abre el formulario de la sesión y guarda con el Cubit. Si falla, avisa y
/// lo vuelve a abrir con lo escrito (RF-10 a RF-14, RF-21).
Future<void> anadirMedidas(
  BuildContext context, {
  DateTime? dia,
  Map<ZonaMedida, String> textos = const {},
}) async {
  final cubit = context.read<MedidasCubit>();
  final state = cubit.state;
  final hoy = state.hoy;
  if (hoy == null) return;
  final sesion = await DialogoSesionMedidas.mostrar(
    context,
    DialogoSesionMedidas(
      unidad: state.unidad,
      hoy: hoy,
      dia: dia,
      textos: textos,
      zonasOcupadas: (d, zonas) => zonasOcupadas(state.medidas, d, zonas),
    ),
  );
  if (sesion == null || !context.mounted || cubit.isClosed) return;
  if (await cubit.guardarSesion(sesion.dia, sesion.valoresCm)) return;
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(AppLocalizations.of(context).comunErrorGuardar)),
  );
  await anadirMedidas(context, dia: sesion.dia, textos: sesion.textos);
}

/// Una fila por zona con medidas, en el orden fijo (RF-5). Al tocarla se
/// abre su detalle y, al volver, se recarga (RF-6).
class _Lista extends StatelessWidget {
  const _Lista({required this.state});

  final MedidasState state;

  @override
  Widget build(BuildContext context) => ListView(
    // Espacio para el botón flotante.
    padding: const EdgeInsets.only(bottom: 96),
    children: [
      for (final resumen in state.resumen)
        _FilaZona(resumen: resumen, state: state),
    ],
  );
}

class _FilaZona extends StatelessWidget {
  const _FilaZona({required this.resumen, required this.state});

  final ResumenZona resumen;
  final MedidasState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final idioma = Localizations.localeOf(context).languageCode;
    String cambio(double cm) => formatearCambioMedida(cm, state.unidad, idioma);
    final cambios = [
      if (resumen.cambioAnteriorCm case final cm?) cambio(cm),
      if ((resumen.cambioPrimeraCm, resumen.diaPrimera) case (
        final cm?,
        final dia?,
      ))
        l10n.medidasDesdePrimera(cambio(cm), formatearFechaCorta(dia, idioma)),
    ];
    return ListTile(
      title: Text(nombreZona(resumen.zona, l10n)),
      subtitle: cambios.isEmpty ? null : Text(cambios.join(' · ')),
      trailing: Text(
        l10n.medidasUltima(
          formatearMedida(resumen.ultima.valorCm, state.unidad, idioma),
          formatearFechaCorta(resumen.ultima.dia, idioma),
        ),
      ),
      onTap: () => _abrirZona(context),
    );
  }

  Future<void> _abrirZona(BuildContext context) async {
    final cubit = context.read<MedidasCubit>();
    await Navigator.of(context)
        .pushNamed(RouteNames.zonaMedida, arguments: resumen.zona);
    if (!cubit.isClosed) await cubit.cargar();
  }
}
