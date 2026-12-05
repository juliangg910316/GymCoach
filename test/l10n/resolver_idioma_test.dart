import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/idioma.dart';
import 'package:gym_coach/l10n/resolver_idioma.dart';

void main() {
  const soportados = [Locale('es'), Locale('pt'), Locale('en')];

  test('español, portugués e inglés se respetan por código de idioma', () {
    expect(
      resolverIdioma(const Locale('es', 'ES'), soportados),
      const Locale('es'),
    );
    expect(
      resolverIdioma(const Locale('pt', 'BR'), soportados),
      const Locale('pt'),
    );
    expect(
      resolverIdioma(const Locale('en', 'US'), soportados),
      const Locale('en'),
    );
  });

  test('cualquier otro idioma o ninguno usa inglés', () {
    expect(
      resolverIdioma(const Locale('de', 'DE'), soportados),
      const Locale('en'),
    );
    expect(resolverIdioma(null, soportados), const Locale('en'));
  });

  test('Idioma del sistema no fija idioma; los demás fijan el suyo', () {
    expect(localeElegido(Idioma.sistema), isNull);
    expect(localeElegido(Idioma.es), const Locale('es'));
    expect(localeElegido(Idioma.pt), const Locale('pt'));
    expect(localeElegido(Idioma.en), const Locale('en'));
  });

  test('con Idioma del sistema y el móvil en francés, inglés', () {
    expect(localeElegido(Idioma.sistema), isNull);
    expect(
      resolverIdioma(const Locale('fr', 'FR'), soportados),
      const Locale('en'),
    );
  });
}
