/// Pantalla principal: barra de navegación inferior con las pestañas.
///
/// Spec 001: Ejercicios y Ajustes. Spec 002: Rutina. Spec 003: Hoy, como
/// primera pestaña (la que se abre al iniciar).
/// Las specs siguientes añaden aquí sus pestañas.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/app_localizations.dart';
import '../../ajustes/view_model/ajustes_cubit.dart';
import '../../ajustes/widgets/ajustes_screen.dart';
import '../../ejercicios/view_model/ejercicios_cubit.dart';
import '../../ejercicios/widgets/ejercicios_screen.dart';
import '../../entrenamiento/view_model/entrenamiento_cubit.dart';
import '../../entrenamiento/widgets/entrenamiento_screen.dart';
import '../../rutina/view_model/rutina_cubit.dart';
import '../../rutina/widgets/rutina_screen.dart';

/// Contenedor de las pestañas (RF-1, RF-2). La pestaña elegida es estado
/// efímero de la interfaz (decisión D-9 del plan).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _pestana = 0;

  void _elegir(int pestana) {
    setState(() => _pestana = pestana);
    // Al entrar en una pestaña se recargan sus datos (p. ej. las unidades
    // elegidas en Ajustes), ya que no hay streams.
    switch (pestana) {
      case 0:
        // Recarga el mismo día (la rutina o el catálogo pueden haber cambiado).
        context.read<EntrenamientoCubit>().cargar();
      case 1:
        context.read<RutinaCubit>().cargar();
      case 2:
        context.read<EjerciciosCubit>().cargar();
      case 3:
        context.read<AjustesCubit>().cargar();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(
        index: _pestana,
        children: const [
          EntrenamientoScreen(),
          RutinaScreen(),
          EjerciciosScreen(),
          AjustesScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _pestana,
        onDestinationSelected: _elegir,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: const Icon(Icons.today),
            label: l10n.navHoy,
          ),
          NavigationDestination(
            icon: const Icon(Icons.event_note_outlined),
            selectedIcon: const Icon(Icons.event_note),
            label: l10n.navRutina,
          ),
          NavigationDestination(
            icon: const Icon(Icons.fitness_center_outlined),
            selectedIcon: const Icon(Icons.fitness_center),
            label: l10n.navEjercicios,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l10n.navAjustes,
          ),
        ],
      ),
    );
  }
}
