import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/business/chart_data.dart';
import 'package:flutter/material.dart';

class CustomBarChart extends StatelessWidget {
  final List<int> chartData;

  const CustomBarChart({super.key, required this.chartData});

  @override
  Widget build(BuildContext context) {
    final List<String> dayLabels = [
      translateLang(context, "MON"),
      translateLang(context, "TUE"),
      translateLang(context, "WED"),
      translateLang(context, "THU"),
      translateLang(context, "FRI"),
      translateLang(context, "SAT"),
      translateLang(context, "SUN"),
    ];

    final List<int> safeChartData =
        chartData.length == 7
            ? chartData
            : List.generate(
              7,
              (index) => index < chartData.length ? chartData[index] : 0,
            );

    final List<ChartData> data = List.generate(
      7,
      (index) =>
          ChartData(dayLabels[index], safeChartData[index].toDouble(), false),
    );

    double maxValue = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    if (maxValue == 0) maxValue = 1;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight - 50;

        return Column(
          children: [
            // Chart Area
            Expanded(
              child: LayoutBuilder(
                builder: (context, chartConstraints) {
                  final maxBarHeight = chartConstraints.maxHeight - 40;

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children:
                        data.map((item) {
                          double barHeight =
                              item.value > 0
                                  ? (item.value / maxValue) * maxBarHeight
                                  : 0;

                          // ✅ حد أدنى للـ bar
                          if (barHeight > 0 && barHeight < 15) {
                            barHeight = 15;
                          }

                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 3.0,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  // Value Label
                                  if (item.value > 0)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 3,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.indigo.shade800,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        _formatNumber(item.value.toInt()),
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: _getFontSize(
                                            item.value.toInt(),
                                          ),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),

                                  // Bar
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 800),
                                    curve: Curves.easeInOut,
                                    width: 16,
                                    height: barHeight,
                                    decoration: BoxDecoration(
                                      color:
                                          maxValue == item.value
                                              ? Colors.blue.shade600
                                              : Colors.blue.shade300,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children:
                  data.map((item) {
                    return Expanded(
                      child: Text(
                        item.day,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ],
        );
      },
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      double value = number / 1000000;
      return value >= 10
          ? '${value.toStringAsFixed(0)}M'
          : '${value.toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      double value = number / 1000;
      return value >= 10
          ? '${value.toStringAsFixed(0)}K'
          : '${value.toStringAsFixed(1)}K';
    }
    return number.toString();
  }

  double _getFontSize(int number) {
    if (number >= 10000) return 7;
    if (number >= 1000) return 8;
    return 9;
  }
}
