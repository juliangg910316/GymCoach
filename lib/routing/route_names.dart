/// Nombres de las rutas de la app.
library;

/// Rutas nombradas.
abstract final class RouteNames {
  /// Pantalla principal con la barra de pestañas.
  static const home = '/';

  /// Formulario de ejercicio propio. Argumento: `int?` (id; `null` = nuevo).
  static const ejercicioForm = '/ejercicio';

  /// Formulario de rutina. Argumento: `bool` (`true` = editar la actual).
  static const rutinaForm = '/rutina/formulario';
}
