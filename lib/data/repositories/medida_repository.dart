/// Contrato del repositorio de las medidas corporales (spec 006).
library;

import '../../domain/models/medida.dart';
import '../../domain/models/zona_medida.dart';
import '../../utils/result.dart';

/// Acceso a las medidas corporales (una por zona y día).
abstract interface class MedidaRepository {
  /// Todas las medidas, del día más antiguo al más reciente y, dentro de un
  /// día, en el orden fijo de las zonas.
  Future<Result<List<Medida>>> listar();

  /// Guarda a la vez las medidas de una sesión ([valoresCm], por zona) en
  /// [dia]. Las zonas que ya tenían medida ese día se sustituyen (RF-13,
  /// RF-14). Si falla una, no se guarda ninguna.
  Future<Result<void>> guardarSesion(
    DateTime dia,
    Map<ZonaMedida, double> valoresCm,
  );

  /// Guarda [medida], sustituyendo la de su zona y día si la había. Si se
  /// edita una medida de otro día, [sustituye] es ese día, que se borra en
  /// la misma operación (RF-15).
  Future<Result<void>> guardar(Medida medida, {DateTime? sustituye});

  /// Borra la medida de [zona] en [dia] (RF-16).
  Future<Result<void>> borrar(ZonaMedida zona, DateTime dia);
}
