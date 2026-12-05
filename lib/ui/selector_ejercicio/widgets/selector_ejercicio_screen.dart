/// Selector de ejercicios para la rutina (RF-14 y RF-28 de la spec 002).
library;

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../ejercicios/widgets/catalogo_ejercicios.dart';

/// Catálogo sin archivados; tocar un ejercicio cierra la pantalla y lo
/// devuelve (`Navigator.pop(ejercicio)`).
class SelectorEjercicioScreen extends StatelessWidget {
  const SelectorEjercicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.selectorEjercicioTitulo)),
      body: CatalogoEjercicios(
        tocarPredefinidos: true,
        onEjercicio: (ejercicio) => Navigator.of(context).pop(ejercicio),
      ),
    );
  }
}
