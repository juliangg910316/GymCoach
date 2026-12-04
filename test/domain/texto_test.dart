import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/texto.dart';

void main() {
  group('normalizar', () {
    test('quita los espacios de los extremos y pasa a minúsculas', () {
      expect(normalizar('  Press MILITAR  '), 'press militar');
    });

    test('quita tildes y diacríticos de es y pt', () {
      expect(normalizar('Pájaros'), 'pajaros');
      expect(normalizar('Elevação pélvica'), 'elevacao pelvica');
      expect(normalizar('Abdômen'), 'abdomen');
      expect(normalizar('Ñandú pingüino'), 'nandu pinguino');
      expect(normalizar('ÀÂÉÈÊÍÓÕÚ'), 'aaeeeioou');
    });

    test('conserva los espacios interiores', () {
      expect(normalizar('Remo  T'), 'remo  t');
    });
  });

  test(
    'sonEquivalentes ignora mayúsculas, tildes y espacios de los extremos',
    () {
      expect(sonEquivalentes('Remo Pájaro', ' remo pajaro '), isTrue);
      expect(sonEquivalentes('Remo', 'Remos'), isFalse);
    },
  );

  test('contiene busca en cualquier posición sin mayúsculas ni tildes', () {
    expect(contiene('Press de banca', 'press'), isTrue);
    expect(contiene('Pájaros', 'pajaro'), isTrue);
    expect(contiene('Sentadilla', 'TADI'), isTrue);
    expect(contiene('Sentadilla', 'press'), isFalse);
  });
}
