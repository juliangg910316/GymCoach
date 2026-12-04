/// Contrato del repositorio de preferencias del usuario.
library;

import '../../domain/models/preferencias.dart';
import '../../domain/models/unidades.dart';
import '../../utils/result.dart';

/// Acceso a las preferencias del usuario (unidades).
abstract interface class PreferenciasRepository {
  /// Preferencias guardadas, o las de por defecto (kg y cm) si no hay.
  Future<Result<Preferencias>> obtener();

  /// Guarda la unidad de peso sin tocar la de medida.
  Future<Result<void>> guardarUnidadPeso(UnidadPeso unidad);

  /// Guarda la unidad de medida sin tocar la de peso.
  Future<Result<void>> guardarUnidadMedida(UnidadMedida unidad);
}
