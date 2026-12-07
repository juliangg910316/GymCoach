/// Nombre traducido de una zona de medidas (spec 006).
library;

import '../../../domain/models/zona_medida.dart';
import '../../../l10n/app_localizations.dart';

/// El nombre de [zona] en el idioma activo.
String nombreZona(ZonaMedida zona, AppLocalizations l10n) => switch (zona) {
  ZonaMedida.cuello => l10n.zonaCuello,
  ZonaMedida.hombros => l10n.zonaHombros,
  ZonaMedida.pecho => l10n.zonaPecho,
  ZonaMedida.cintura => l10n.zonaCintura,
  ZonaMedida.cadera => l10n.zonaCadera,
  ZonaMedida.brazoIzquierdo => l10n.zonaBrazoIzquierdo,
  ZonaMedida.brazoDerecho => l10n.zonaBrazoDerecho,
  ZonaMedida.antebrazo => l10n.zonaAntebrazo,
  ZonaMedida.musloIzquierdo => l10n.zonaMusloIzquierdo,
  ZonaMedida.musloDerecho => l10n.zonaMusloDerecho,
  ZonaMedida.gemelo => l10n.zonaGemelo,
};
