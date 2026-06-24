import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PieChartWidget extends StatelessWidget {
  final Map<String, double> categoryData;

  const PieChartWidget({super.key, required this.categoryData});

  static const List<Color> colors = [
    Colors.purple,
    Colors.blue,
    Colors.orange,
    Colors.green,
    Colors.red,
  ];

  @override
  Widget build(BuildContext context) {
    final entries = categoryData.entries.toList();

    return SizedBox(
      height: 250,
      child: PieChart(
        PieChartData(
          sections: List.generate(entries.length, (i) {
            final e = entries[i];

            return PieChartSectionData(
              value: e.value,
              title: e.key,
              radius: 70,
              color: colors[i % colors.length],
              titleStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            );
          }),
        ),
      ),
    );
  }
}
