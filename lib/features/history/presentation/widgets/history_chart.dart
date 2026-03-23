import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/history_entry.dart';

class HistoryChart extends StatefulWidget {
  final List<HistoryEntry> entries;

  const HistoryChart({super.key, required this.entries});

  @override
  State<HistoryChart> createState() => _HistoryChartState();
}

class _HistoryChartState extends State<HistoryChart> {
  bool _showMoisture = true;
  bool _showTemperature = true;
  bool _showHumidity = false;

  List<HistoryEntry> get _sorted {
    final list = [...widget.entries];
    list.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return list.take(8).toList();
  }

  List<FlSpot> _spots(double Function(HistoryEntry) selector) {
    return _sorted.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), selector(e.value));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.entries.isEmpty) return const SizedBox.shrink();

    final sorted = _sorted;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sensor History', style: AppTextStyles.headingSmall),
            const SizedBox(height: 12),
            Row(
              children: [
                _LegendChip(
                  label: 'Moisture',
                  color: AppColors.chartMoisture,
                  active: _showMoisture,
                  onTap: () => setState(() => _showMoisture = !_showMoisture),
                ),
                const SizedBox(width: 8),
                _LegendChip(
                  label: 'Temp',
                  color: AppColors.chartTemperature,
                  active: _showTemperature,
                  onTap: () => setState(() => _showTemperature = !_showTemperature),
                ),
                const SizedBox(width: 8),
                _LegendChip(
                  label: 'Humidity',
                  color: AppColors.chartHumidity,
                  active: _showHumidity,
                  onTap: () => setState(() => _showHumidity = !_showHumidity),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) => const FlLine(
                      color: AppColors.divider,
                      strokeWidth: 1,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        getTitlesWidget: (value, _) => Text(
                          value.toInt().toString(),
                          style: AppTextStyles.bodySmall,
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, _) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= sorted.length) return const SizedBox.shrink();
                          return Text(
                            DateFormatter.toTimeOnly(sorted[idx].timestamp),
                            style: AppTextStyles.bodySmall,
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    if (_showMoisture)
                      _buildLine(_spots((e) => e.moisture), AppColors.chartMoisture),
                    if (_showTemperature)
                      _buildLine(_spots((e) => e.temperature), AppColors.chartTemperature),
                    if (_showHumidity)
                      _buildLine(_spots((e) => e.humidity), AppColors.chartHumidity),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  LineChartBarData _buildLine(List<FlSpot> spots, Color color) {
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      color: color,
      barWidth: 2.5,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        color: color.withValues(alpha: 0.07),
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  final String label;
  final Color color;
  final bool active;
  final VoidCallback onTap;

  const _LegendChip({
    required this.label,
    required this.color,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active ? color.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? color : AppColors.divider,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: active ? color : AppColors.textHint,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: active ? color : AppColors.textHint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
