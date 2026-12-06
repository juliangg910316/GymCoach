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

  /// Selector de ejercicios. Devuelve el `Ejercicio` elegido o `null`.
  static const selectorEjercicio = '/ejercicio/elegir';

  /// Día de la rutina. Argumento: `({int semana, int diaSemana})`.
  static const diaRutina = '/rutina/dia';

  /// Asistencia. Argumento: `DateTime` (día mostrado en Hoy). Devuelve el
  /// día tocado o `null`.
  static const asistencia = '/asistencia';

  /// Peso corporal (spec 005). Sin argumentos.
  static const pesoCorporal = '/peso';
}
