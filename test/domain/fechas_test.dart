import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/fechas.dart';

void main() {
  test('soloFecha quita la hora', () {
    expect(soloFecha(DateTime(2026, 1, 22, 23, 59)), DateTime(2026, 1, 22));
  });

  group('lunesDe', () {
    test('un lunes es su propio lunes', () {
      expect(lunesDe(DateTime(2026, 1, 19, 8)), DateTime(2026, 1, 19));
    });

    test('miércoles y domingo vuelven al lunes anterior', () {
      expect(lunesDe(DateTime(2026, 1, 21)), DateTime(2026, 1, 19));
      expect(lunesDe(DateTime(2026, 1, 25)), DateTime(2026, 1, 19));
    });

    test('cruza el cambio de mes y de año', () {
      expect(lunesDe(DateTime(2026, 1, 1)), DateTime(2025, 12, 29));
      expect(lunesDe(DateTime(2026, 3, 1)), DateTime(2026, 2, 23));
    });
  });

  group('diasEntre', () {
    test('cuenta días en ambos sentidos', () {
      expect(diasEntre(DateTime(2025, 12, 29), DateTime(2026, 1, 22)), 24);
      expect(diasEntre(DateTime(2026, 1, 22), DateTime(2025, 12, 29)), -24);
      expect(diasEntre(DateTime(2026, 1, 22, 23), DateTime(2026, 1, 22, 1)), 0);
    });

    test('no le afecta el cambio de hora', () {
      // En Europa, la hora cambia la madrugada del 29 de marzo de 2026.
      expect(diasEntre(DateTime(2026, 3, 23), DateTime(2026, 3, 30)), 7);
      expect(diasEntre(DateTime(2026, 3, 29), DateTime(2026, 3, 30)), 1);
      expect(diasEntre(DateTime(2026, 10, 19), DateTime(2026, 10, 26)), 7);
    });
  });

  test('sumarDias respeta el calendario y el cambio de hora', () {
    expect(sumarDias(DateTime(2026, 3, 23), 7), DateTime(2026, 3, 30));
    expect(sumarDias(DateTime(2025, 12, 29), 7), DateTime(2026, 1, 5));
  });

  test('ida y vuelta con el texto yyyy-MM-dd', () {
    expect(aTextoIso(DateTime(2026, 1, 5, 10)), '2026-01-05');
    expect(desdeTextoIso('2026-01-05'), DateTime(2026, 1, 5));
    expect(
      desdeTextoIso(aTextoIso(DateTime(2025, 12, 29))),
      DateTime(2025, 12, 29),
    );
  });
}
