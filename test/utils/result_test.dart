import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/utils/result.dart';

void main() {
  String describir(Result<int> resultado) => switch (resultado) {
    Ok(:final value) => 'ok $value',
    Error(:final error) => 'error $error',
  };

  test('Ok lleva el valor', () {
    expect(describir(const Result.ok(3)), 'ok 3');
  });

  test('Error lleva la excepción', () {
    expect(
      describir(Result.error(Exception('fallo'))),
      'error Exception: fallo',
    );
  });
}
