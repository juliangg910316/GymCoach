/// Resultado de una operación que puede fallar.
///
/// Los repositorios devuelven `Future<Result<T>>` en lugar de lanzar
/// excepciones hacia la interfaz; quien lo recibe hace `switch` sobre
/// [Ok] y [Error].
library;

/// Éxito ([Ok]) o fallo ([Error]) de una operación.
sealed class Result<T> {
  const Result();

  /// Atajo para crear un [Ok].
  const factory Result.ok(T value) = Ok<T>;

  /// Atajo para crear un [Error].
  const factory Result.error(Exception error) = Error<T>;
}

/// La operación terminó bien y devuelve [value].
final class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';
}

/// La operación falló con [error].
final class Error<T> extends Result<T> {
  const Error(this.error);

  final Exception error;

  @override
  String toString() => 'Result<$T>.error($error)';
}
