/// Pantalla del catálogo de ejercicios (pestaña Ejercicios).
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/app_localizations.dart';
import '../../../routing/route_names.dart';
import '../view_model/ejercicios_cubit.dart';
import 'catalogo_ejercicios.dart';

/// Catálogo agrupado por grupo muscular, con buscador y filtro. Tocar un
/// ejercicio propio abre su formulario.
class EjerciciosScreen extends StatefulWidget {
  const EjerciciosScreen({super.key});

  @override
  State<EjerciciosScreen> createState() => _EjerciciosScreenState();
}

class _EjerciciosScreenState extends State<EjerciciosScreen> {
  /// Abre el formulario (nuevo si [id] es `null`) y recarga al volver.
  Future<void> _abrirFormulario(int? id) async {
    final cubit = context.read<EjerciciosCubit>();
    await Navigator.of(context)
        .pushNamed(RouteNames.ejercicioForm, arguments: id);
    if (mounted) await cubit.cargar();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navEjercicios)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(null),
        icon: const Icon(Icons.add),
        label: Text(l10n.ejerciciosAnadir),
      ),
      body: CatalogoEjercicios(
        onEjercicio: (ejercicio) => _abrirFormulario(ejercicio.id),
      ),
    );
  }
}
