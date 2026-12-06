/// Contrato del repositorio del peso corporal (spec 005).
library;

import '../../domain/models/registro_peso.dart';
import '../../utils/result.dart';

/// Acceso a los registros de peso corporal (uno por día).
abstract interface class PesoRepository {
  /// Todos los registros, del más antiguo al más reciente.
  Future<Result<List<RegistroPeso>>> listar();

  /// Guarda [registro]. Si su día ya tenía uno, lo sustituye (RF-14). Si
  /// se edita un registro de otro día, [sustituye] es ese día, que se borra
  /// en la misma operación (RF-15; plan §4.6).
  Future<Result<void>> guardar(RegistroPeso registro, {DateTime? sustituye});

  /// Borra el registro de [dia] (RF-16).
  Future<Result<void>> borrar(DateTime dia);
}
