import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/utils/formatters.dart';

void main() {
  setUpAll(initializeDateFormatting);

  test('peso en la unidad elegida, 1 decimal y sin decimal si es cero', () {
    expect(formatearPeso(45.36, UnidadPeso.lb, 'es'), '100 lb');
    expect(formatearPeso(45.36, UnidadPeso.kg, 'es'), '45,4 kg');
    expect(formatearPeso(80, UnidadPeso.kg, 'es'), '80 kg');
  });

  test('medida en la unidad elegida', () {
    expect(formatearMedida(38.10, UnidadMedida.inch, 'es'), '15 in');
    expect(formatearMedida(92.55, UnidadMedida.cm, 'es'), '92,6 cm');
  });

  test('separador decimal del idioma activo y sin separador de miles', () {
    expect(formatearPeso(22.5, UnidadPeso.kg, 'es'), '22,5 kg');
    expect(formatearPeso(22.5, UnidadPeso.kg, 'pt'), '22,5 kg');
    expect(formatearPeso(22.5, UnidadPeso.kg, 'en'), '22.5 kg');
    expect(formatearPeso(453.59, UnidadPeso.lb, 'en'), '1000 lb');
    expect(formatearPeso(1000, UnidadPeso.kg, 'es'), '1000 kg');
  });

  test('peso cero', () {
    expect(formatearPeso(0, UnidadPeso.kg, 'es'), '0 kg');
    expect(formatearPeso(0, UnidadPeso.lb, 'en'), '0 lb');
  });

  test('fecha larga sin año, como en la spec', () {
    final lunes = DateTime(2025, 12, 8);
    expect(formatearFechaLarga(lunes, 'es'), 'lunes 8 de diciembre');
    expect(formatearFechaLarga(lunes, 'pt'), 'segunda-feira, 8 de dezembro');
    expect(formatearFechaLarga(lunes, 'en'), 'Monday, December 8');
  });

  test('fecha corta para la última vez', () {
    final dia = DateTime(2026, 1, 12);
    expect(formatearFechaCorta(dia, 'es'), '12 ene');
    expect(formatearFechaCorta(dia, 'pt'), '12 de jan.');
    expect(formatearFechaCorta(dia, 'en'), 'Jan 12');
  });

  test('mes y año del calendario de asistencia', () {
    final enero = DateTime(2026, 1, 22);
    expect(formatearMes(enero, 'es'), 'enero de 2026');
    expect(formatearMes(enero, 'pt'), 'janeiro de 2026');
    expect(formatearMes(enero, 'en'), 'January 2026');
  });

  test('iniciales de los días de lunes a domingo', () {
    expect(inicialesDias('es'), ['L', 'M', 'X', 'J', 'V', 'S', 'D']);
    expect(inicialesDias('pt'), ['S', 'T', 'Q', 'Q', 'S', 'S', 'D']);
    expect(inicialesDias('en'), ['M', 'T', 'W', 'T', 'F', 'S', 'S']);
  });

  test('cambio de peso con signo', () {
    expect(formatearCambioPeso(-0.8, UnidadPeso.kg, 'es'), '−0,8 kg');
    expect(formatearCambioPeso(1.2, UnidadPeso.kg, 'en'), '+1.2 kg');
    expect(formatearCambioPeso(0.01, UnidadPeso.kg, 'es'), '0 kg');
    expect(formatearCambioPeso(-2.8, UnidadPeso.lb, 'es'), '−6,2 lb');
  });

  test('fecha con año para el formulario', () {
    final lunes = DateTime(2025, 12, 8);
    expect(formatearFecha(lunes, 'es'), contains('2025'));
    expect(formatearFecha(lunes, 'es'), contains('diciembre'));
    expect(formatearFecha(lunes, 'en'), contains('December'));
  });

  test('peso editable: número en la unidad, hasta 2 decimales', () {
    expect(formatearPesoEditable(45.36, UnidadPeso.kg, 'es'), '45,36');
    expect(formatearPesoEditable(45.36, UnidadPeso.lb, 'es'), '100');
    expect(formatearPesoEditable(60, UnidadPeso.kg, 'en'), '60');
    expect(formatearPesoEditable(22.5, UnidadPeso.kg, 'en'), '22.5');
  });

  test('medidas: en la unidad, con signo y editables', () {
    expect(formatearMedidaEnUnidad(33.3, UnidadMedida.inch, 'es'), '33,3 in');
    expect(simboloMedida(UnidadMedida.cm), 'cm');
    expect(simboloMedida(UnidadMedida.inch), 'in');
    expect(formatearCambioMedida(-0.7, UnidadMedida.cm, 'es'), '−0,7 cm');
    expect(formatearCambioMedida(1, UnidadMedida.cm, 'en'), '+1 cm');
    expect(formatearCambioMedida(0.01, UnidadMedida.cm, 'es'), '0 cm');
    expect(formatearCambioMedida(-2.54, UnidadMedida.inch, 'es'), '−1 in');
    expect(formatearMedidaEditable(84.5, UnidadMedida.cm, 'es'), '84,5');
    expect(formatearMedidaEditable(84.5, UnidadMedida.inch, 'en'), '33.3');
  });
}
