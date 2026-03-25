import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/status_badge_widget.dart';
import '../library_screen.dart';

class ReadingStatsWidget extends StatelessWidget {
  final List<BookData> books;

  const ReadingStatsWidget({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    final reading = books.where((b) => b.status == BookStatus.reading).length;
    final finished = books.where((b) => b.status == BookStatus.finished).length;
    final unread = books.where((b) => b.status == BookStatus.unread).length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Reading Activity',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.onSurface,
                ),
              ),
              Text(
                'Last 7 days',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  color: AppTheme.outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(height: 80, child: _ReadingBarChart()),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatChip(
                label: 'Reading',
                value: '$reading',
                color: AppTheme.primary,
              ),
              const SizedBox(width: 8),
              _StatChip(
                label: 'Finished',
                value: '$finished',
                color: AppTheme.success,
              ),
              const SizedBox(width: 8),
              _StatChip(
                label: 'Unread',
                value: '$unread',
                color: AppTheme.outline,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReadingBarChart extends StatelessWidget {
  final List<double> _dailyMinutes = [42, 0, 78, 35, 90, 25, 55];
  final List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  _ReadingBarChart();

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.primary;
    final today = DateTime.now().weekday - 1;

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 120,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            tooltipBgColor: AppTheme.onSurface,
            tooltipRoundedRadius: 6,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              return BarTooltipItem(
                '${_dailyMinutes[group.x].round()}m',
                GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _days[value.toInt()],
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 9,
                      color: value.toInt() == today
                          ? AppTheme.primary
                          : AppTheme.outline,
                      fontWeight: value.toInt() == today
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                );
              },
              reservedSize: 20,
            ),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 60,
          getDrawingHorizontalLine: (_) => const FlLine(
            color: AppTheme.outlineVariant,
            strokeWidth: 1,
            dashArray: [4, 4],
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(7, (i) {
          final isToday = i == today;
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: _dailyMinutes[i],
                width: 14,
                borderRadius: BorderRadius.circular(4),
                color: isToday ? primary : primary.withAlpha(77),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        decoration: BoxDecoration(
          color: color.withAlpha(20),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: color,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                color: color.withAlpha(179),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}