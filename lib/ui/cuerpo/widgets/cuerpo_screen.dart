/// Pantalla Cuerpo (spec 006, RF-1 a RF-4): pestañas Peso y Medidas. El
/// botón flotante y el menú del objetivo dependen de la pestaña elegida.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/app_localizations.dart';
import '../../medidas/view_model/medidas_cubit.dart';
import '../../medidas/view_model/medidas_state.dart';
import '../../medidas/widgets/medidas_pestana.dart';
import '../../peso/view_model/peso_cubit.dart';
import '../../peso/view_model/peso_state.dart';
import '../../peso/widgets/peso_pestana.dart';

/// Pantalla Cuerpo. Se abre siempre en la pestaña Peso (D-11).
class CuerpoScreen extends StatefulWidget {
  const CuerpoScreen({super.key});

  @override
  State<CuerpoScreen> createState() => _CuerpoScreenState();
}

class _CuerpoScreenState extends State<CuerpoScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _pestanas = TabController(length: 2, vsync: this)
    ..addListener(_alCambiarPestana);

  /// Pestaña elegida: 0 = Peso, 1 = Medidas.
  int _indice = 0;

  void _alCambiarPestana() {
    if (_pestanas.index != _indice) setState(() => _indice = _pestanas.index);
  }

  @override
  void dispose() {
    _pestanas.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pesoListo = context.select(
      (PesoCubit c) => c.state.status == PesoStatus.listo,
    );
    final medidasListas = context.select(
      (MedidasCubit c) => c.state.status == MedidasStatus.listo,
    );
    final enPeso = _indice == 0;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cuerpoTitulo),
        actions: [
          if (enPeso && pesoListo)
            PopupMenuButton<void>(
              itemBuilder: (_) => [
                PopupMenuItem(
                  onTap: () => editarObjetivo(context),
                  child: Text(l10n.pesoObjetivo),
                ),
              ],
            ),
        ],
        bottom: TabBar(
          controller: _pestanas,
          tabs: [
            Tab(text: l10n.cuerpoPestanaPeso),
            Tab(text: l10n.cuerpoPestanaMedidas),
          ],
        ),
      ),
      floatingActionButton: switch ((enPeso, pesoListo, medidasListas)) {
        (true, true, _) => FloatingActionButton.extended(
          key: const ValueKey('anadirPeso'),
          onPressed: () => editarPeso(context),
          icon: const Icon(Icons.add),
          label: Text(l10n.pesoAnadir),
        ),
        (false, _, true) => FloatingActionButton.extended(
          key: const ValueKey('anadirMedidas'),
          onPressed: () => anadirMedidas(context),
          icon: const Icon(Icons.add),
          label: Text(l10n.medidasAnadir),
        ),
        _ => null,
      },
      body: TabBarView(
        controller: _pestanas,
        children: const [PesoPestana(), MedidasPestana()],
      ),
    );
  }
}
