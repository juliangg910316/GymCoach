/// Idioma de la interfaz elegido en Ajustes (RF-36 de la spec 001).
library;

/// `sistema` sigue el idioma del móvil; los demás fijan uno de los tres
/// idiomas de la app (el nombre del valor es su código de idioma).
enum Idioma { sistema, es, pt, en }
