/// Elección del idioma de la interfaz a partir del idioma del móvil.
///
/// Se usa como `localeResolutionCallback` de la app: español, portugués o
/// inglés según el código de idioma; en cualquier otro caso, inglés
/// (decisión del autor en `docs/ESPECIFICACION.md`).
library;

import 'dart:ui';

/// Idioma de reserva cuando el del móvil no está soportado.
const idiomaReserva = Locale('en');

/// Devuelve el idioma soportado con el mismo código que [locale], o
/// [idiomaReserva] si no hay ninguno.
Locale resolverIdioma(Locale? locale, Iterable<Locale> soportados) {
  for (final soportado in soportados) {
    if (soportado.languageCode == locale?.languageCode) {
      return soportado;
    }
  }
  return idiomaReserva;
}
