---
description: Tema visual, idiomas (ARB) y formato de pesos, medidas y fechas.
globs: ["lib/ui/**", "lib/l10n/**", "lib/main.dart"]
paths:
  - "lib/ui/**"
  - "lib/l10n/**"
  - "lib/main.dart"
---

# Tema, idiomas y formatos

## Objetivo

- Tema Material 3 en `lib/ui/core/themes/app_theme.dart`. La paleta, el modo oscuro y la tipografía se deciden en la spec de diseño (`009-diseno-visual`); hasta entonces, un `ColorScheme` provisional.
- Interfaz en español, portugués e inglés; pesos en kg o lb y medidas en cm o in, según las preferencias.
- Pensada para usarse **en el gimnasio**: zonas táctiles grandes y entrada de series en pocos toques.

## Reglas

- **Colores y tipografía** siempre desde el tema: `Theme.of(context).colorScheme` y `.textTheme`. Nada de `Colors.*`, `Color(0x…)` ni `fontSize` fuera de `lib/ui/core/themes/`.
- Estados (hecho / no hecho, asistió / faltó, récord) con color del tema **y** icono o texto: el color nunca es la única pista.
- Medidas repetidas (márgenes, radios, zona táctil mínima de 48) en `lib/ui/core/themes/dimens.dart`.
- **Widgets compartidos** en `lib/ui/core/ui/` (estado vacío, error, avisos, campo de peso). Los de una sola pantalla, privados (`_Nombre`) en su archivo.

## Idiomas (l10n)

- `flutter_localizations` + `generate: true` + `l10n.yaml`. Plantilla: `lib/l10n/app_es.arb`; traducciones: `app_pt.arb` y `app_en.arb`. Las tres siempre con las mismas claves.
- `supportedLocales: [es, pt, en]`; si el idioma del móvil no es ninguno de los tres, se usa el de reserva que fije `docs/ESPECIFICACION.md` (`localeResolutionCallback`).
- **Ningún texto visible escrito en un widget**: todo con `AppLocalizations.of(context)`. Claves en `lowerCamelCase` agrupadas por pantalla (`rutinaGuardar`, `entrenamientoSerieNueva`).
- Plurales y textos con datos con la sintaxis ICU de los ARB, no concatenando.
- Los ejercicios predefinidos se traducen con su clave (`ejercicio_press_banca`); los propios del usuario se muestran tal cual.
- Las respuestas del coach de IA llegan ya en el idioma activo (se envía el código de idioma a la función).

## Formatos

- **Pesos y medidas**: siempre a través de `lib/utils/formatters.dart`, que recibe el valor en kg/cm, la unidad preferida y el idioma activo (`NumberFormat` con 0–1 decimales: `82,5 kg`, `181.9 lb`). Nunca `toStringAsFixed` ni concatenar `' kg'`.
- **Entrada**: teclado numérico; acepta coma o punto decimal; la conversión a kg/cm es una función pura de `domain/` con tests.
- **Fechas**: `DateFormat` con el idioma activo (`4 de diciembre` / `4 de dezembro` / `December 4`).

## Anti-patrones

- `Text('Guardar')` o cualquier texto literal visible.
- Mostrar un peso sin pasar por el formateador (unidad e idioma).
- Usar solo rojo/verde para distinguir estados.

## Checklist

- [ ] Sin colores ni tamaños de texto fijos en widgets.
- [ ] Claves nuevas en `app_es.arb`, `app_pt.arb` y `app_en.arb`, y `flutter gen-l10n` ejecutado.
- [ ] Pesos, medidas y fechas formateados según la unidad y el idioma activos.
