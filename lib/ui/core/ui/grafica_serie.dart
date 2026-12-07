/// Gráfica de línea del peso corporal (spec 005, RF-4, RF-6 y RF-7), con
/// `fl_chart` (dependencia aprobada por el autor).
library;

import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../domain/fechas.dart';
import '../../../domain/models/registro_peso.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/unidades.dart' show desdeKg;
import '../../../utils/formatters.dart';

/// Un punto por registro: el eje X son los días reales desde el primero
/// (huecos proporcionales al tiempo, plan §10, D-6) y el eje Y, el peso en
/// [unidad]. El objetivo, si hay, es una línea horizontal discontinua.
/// Necesita al menos 2 registros.
class GraficaPeso extends StatelessWidget {
  const GraficaPeso({
    required this.registros,
    required this.unidad,
    required this.objetivoKg,
    super.key,
  });

  final List<RegistroPeso> registros;
  final UnidadPeso unidad;
  final double? objetivoKg;

  @override
  Widget build(BuildContext context) {
    final idioma = Localizations.localeOf(context).languageCode;
    final colores = Theme.of(context).colorScheme;
    final estilo = Theme.of(context).textTheme.labelSmall;
    final primero = registros.first.dia;
    final puntos = [
      for (final r in registros)
        FlSpot(diasEntre(primero, r.dia).toDouble(), desdeKg(r.pesoKg, unidad)),
    ];
    final objetivo = switch (objetivoKg) {
      final kg? => desdeKg(kg, unidad),
      null => null,
    };
    final valores = [for (final p in puntos) p.y, ?objetivo];
    final minY = (valores.reduce(math.min) - 1).floorToDouble();
    final maxY = (valores.reduce(math.max) + 1).ceilToDouble();
    final maxX = math.max(puntos.last.x, 1).toDouble();

    String fecha(double x) =>
        formatearFechaCorta(sumarDias(primero, x.round()), idioma);

    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: maxX,
          minY: minY,
          maxY: maxY,
          lineBarsData: [
            LineChartBarData(
              spots: puntos,
              color: colores.primary,
              barWidth: 3,
              dotData: const FlDotData(),
            ),
          ],
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              if (objetivo != null)
                HorizontalLine(
                  y: objetivo,
                  color: colores.tertiary,
                  dashArray: [6, 4],
                  label: HorizontalLineLabel(
                    show: true,
                    alignment: Alignment.topRight,
                    style: estilo?.copyWith(color: colores.tertiary),
                    labelResolver: (_) =>
                        formatearPesoEnUnidad(objetivo, unidad, idioma),
                  ),
                ),
            ],
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => colores.inverseSurface,
              getTooltipItems: (tocados) => [
                for (final t in tocados)
                  LineTooltipItem(
                    '${fecha(t.x)}\n'
                    '${formatearPesoEnUnidad(t.y, unidad, idioma)}',
                    TextStyle(color: colores.onInverseSurface),
                  ),
              ],
            ),
          ),
          gridData: const FlGridData(drawVerticalLine: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (valor, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(meta.formattedValue, style: estilo),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: math.max(1, (maxX / 3).ceilToDouble()),
                getTitlesWidget: (valor, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(fecha(valor), style: estilo),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
