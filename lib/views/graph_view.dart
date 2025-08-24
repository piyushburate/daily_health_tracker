import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GraphView extends StatefulWidget {
  final List<int> steps = [3500, 4200, 3000, 5500, 6000, 7500, 5000];

  GraphView({super.key});

  @override
  State<GraphView> createState() => _GraphViewState();
}

class _GraphViewState extends State<GraphView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<FlSpot> getAnimatedSpots() {
    return List.generate(
      widget.steps.length,
      (i) => FlSpot(i.toDouble(), widget.steps[i] * _animation.value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Weekly Steps",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: colorScheme.secondary,
            ),
          ).animate().fadeIn(duration: 600.ms),
          SizedBox(
            height: 280,
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return LineChart(
                  LineChartData(
                    gridData: FlGridData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            final days = [
                              'Mon',
                              'Tue',
                              'Wed',
                              'Thu',
                              'Fri',
                              'Sat',
                              'Sun',
                            ];
                            return Text(
                              days[value.toInt()],
                              style: TextStyle(
                                color: colorScheme.secondary,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ).animate().fadeIn(
                              duration: 800.ms,
                              delay: (value * 80).ms,
                            );
                          },
                        ),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    minX: 0,
                    maxX: 6,
                    minY: 0,
                    maxY: 8000,
                    lineBarsData: [
                      LineChartBarData(
                        spots: getAnimatedSpots(),
                        isCurved: true,
                        color: colorScheme.secondary,
                        barWidth: 5,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, barData, index, flSpot) {
                            return FlDotCirclePainter(
                              radius: 6,
                              color: colorScheme.onSecondary,
                              strokeWidth: 3,
                              strokeColor: colorScheme.secondary,
                            );
                          },
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: colorScheme.secondary.withAlpha(38),
                        ),
                      ),
                    ],
                    lineTouchData: LineTouchData(
                      enabled: true,
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipColor: (touchedSpot) =>
                            colorScheme.secondaryContainer,
                        getTooltipItems: (List<LineBarSpot> touchedSpots) {
                          return touchedSpots.map((lineBarSpot) {
                            final day = [
                              'Mon',
                              'Tue',
                              'Wed',
                              'Thu',
                              'Fri',
                              'Sat',
                              'Sun',
                            ][lineBarSpot.x.toInt()];
                            return LineTooltipItem(
                              '$day\n${lineBarSpot.y.toInt()} steps',
                              TextStyle(
                                color: colorScheme.secondary,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            );
                          }).toList();
                        },
                      ),
                      handleBuiltInTouches: true,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
