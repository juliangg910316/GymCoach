/// Normalización de texto para comparar y buscar nombres.
///
/// Dos nombres son equivalentes si coinciden tras quitar los espacios de
/// los extremos, sin distinguir mayúsculas ni tildes (spec 001). La ñ y la
/// ç se tratan como n y c (decisión D-4 del plan).
library;

/// Letras con diacríticos (en minúscula) y su letra base.
const _sinDiacriticos = {
  'á': 'a', 'à': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a', //
  'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e', //
  'í': 'i', 'ì': 'i', 'î': 'i', 'ï': 'i', //
  'ó': 'o', 'ò': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', //
  'ú': 'u', 'ù': 'u', 'û': 'u', 'ü': 'u', //
  'ñ': 'n', 'ç': 'c', //
};

/// Quita los espacios de los extremos, pasa a minúsculas y quita las
/// tildes y los diacríticos. Los espacios interiores se conservan.
String normalizar(String texto) {
  final buffer = StringBuffer();
  for (final letra in texto.trim().toLowerCase().split('')) {
    buffer.write(_sinDiacriticos[letra] ?? letra);
  }
  return buffer.toString();
}

/// `true` si [a] y [b] son nombres equivalentes.
bool sonEquivalentes(String a, String b) => normalizar(a) == normalizar(b);

/// `true` si [texto] contiene [consulta] en cualquier posición, sin
/// distinguir mayúsculas ni tildes.
bool contiene(String texto, String consulta) =>
    normalizar(texto).contains(normalizar(consulta));
