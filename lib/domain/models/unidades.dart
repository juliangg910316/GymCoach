/// Unidades que puede elegir el usuario para ver e introducir datos.
///
/// Los datos se guardan siempre en kg y cm; estas unidades solo afectan a
/// cómo se muestran y se escriben.
library;

/// Unidad de peso preferida.
enum UnidadPeso { kg, lb }

/// Unidad de medida corporal preferida (`inch` porque `in` es palabra
/// reservada).
enum UnidadMedida { cm, inch }
