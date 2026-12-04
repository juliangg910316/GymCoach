import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/validaciones_ejercicio.dart';

void main() {
  const ocupados = ['Press de banca', 'Remo T'];

  group('validarNombreEjercicio', () {
    test('vacío o solo espacios → vacio', () {
      expect(
        validarNombreEjercicio('', nombresOcupados: ocupados),
        ErrorNombre.vacio,
      );
      expect(
        validarNombreEjercicio('   ', nombresOcupados: ocupados),
        ErrorNombre.vacio,
      );
    });

    test('40 caracteres es válido; 41 → demasiadoLargo', () {
      final cuarenta = 'a' * 40;
      expect(
        validarNombreEjercicio(cuarenta, nombresOcupados: ocupados),
        isNull,
      );
      expect(
        validarNombreEjercicio('  $cuarenta  ', nombresOcupados: ocupados),
        isNull,
      );
      expect(
        validarNombreEjercicio('${cuarenta}a', nombresOcupados: ocupados),
        ErrorNombre.demasiadoLargo,
      );
    });

    test('un emoji compuesto cuenta como un carácter', () {
      final nombre = '${'a' * 39}👨‍👩‍👧';
      expect(validarNombreEjercicio(nombre, nombresOcupados: ocupados), isNull);
      expect(
        validarNombreEjercicio('${nombre}b', nombresOcupados: ocupados),
        ErrorNombre.demasiadoLargo,
      );
    });

    test('equivalente a un ocupado → repetido', () {
      expect(
        validarNombreEjercicio('press de BANCA', nombresOcupados: ocupados),
        ErrorNombre.repetido,
      );
      expect(
        validarNombreEjercicio('  remo t ', nombresOcupados: ocupados),
        ErrorNombre.repetido,
      );
      expect(
        validarNombreEjercicio('Préss de banca', nombresOcupados: ocupados),
        ErrorNombre.repetido,
      );
    });

    test('un nombre libre es válido', () {
      expect(
        validarNombreEjercicio('Remo Pendlay', nombresOcupados: ocupados),
        isNull,
      );
    });
  });

  test('validarGrupo exige un grupo', () {
    expect(validarGrupo(null), isFalse);
    expect(validarGrupo(GrupoMuscular.espalda), isTrue);
  });
}
