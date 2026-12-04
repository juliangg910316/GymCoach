/// Tema visual de la app (Material 3).
///
/// Paleta provisional: los colores, el modo oscuro y la tipografía
/// definitivos se deciden en la spec 009 (diseño visual).
library;

import 'package:flutter/material.dart';

/// Temas de la app.
abstract final class AppTheme {
  /// Color semilla provisional.
  static const _semilla = Color(0xFF2E7D32);

  /// Tema claro.
  static final ThemeData light = ThemeData(
    colorScheme: .fromSeed(seedColor: _semilla),
  );
}
