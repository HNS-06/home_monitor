import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:energy_optimizer/utils/constants.dart';
import 'package:intl/intl.dart';

class ConsumptionChart extends StatefulWidget {
  @override
  _ConsumptionChartState createState() => _ConsumptionChartState();
}

class _ConsumptionChartState extends State<ConsumptionChart> {
  List<ChartData> _chartData = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadChartData();
  }

  Future<void> _loadChartData() async {
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        _chartData = [
          ChartData('Mon', 12.4, 8.2),
          ChartData('Tue', 11.8, 7.5),
          ChartData('Wed', 13.2, 8.9),
          ChartData('Thu', 12.1, 7.8),
          ChartData('Fri', 14.5, 9.3),
          ChartData('Sat', 15.2, 10.1),
          ChartData('Sun', 13.8, 9.0),
        ];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return SizedBox(
        height: 200,
        child: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView( // ✅ FIX
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Weekly Consumption',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                _buildLegend(),
              ],
            ),

            const SizedBox(height: 20),

            /// CHART
            SizedBox(
              height: 220,
              width: double.infinity,
              child: SfCartesianChart(
                plotAreaBorderWidth: 0,
                margin: EdgeInsets.zero,
                primaryXAxis: CategoryAxis(
                  axisLine: const AxisLine(width: 0),
                  majorGridLines: const MajorGridLines(width: 0),
                  majorTickLines: const MajorTickLines(size: 0),
                  labelStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                primaryYAxis: NumericAxis(
                  axisLine: const AxisLine(width: 0),
                  majorGridLines: MajorGridLines(
                    width: 1,
                    color: Colors.white.withOpacity(0.15),
                    dashArray: const [3, 3],
                  ),
                  majorTickLines: const MajorTickLines(size: 0),
                  labelStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  numberFormat: NumberFormat('#'),
                  minimum: 0,
                  maximum: 20,
                  interval: 5,
                ),
                series: <CartesianSeries>[
                  ColumnSeries<ChartData, String>(
                    dataSource: _chartData,
                    xValueMapper: (d, _) => d.x,
                    yValueMapper: (d, _) => d.y1,
                    color: AppColors.primary,
                    width: 0.45,
                    spacing: 0.25,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(4)),
                  ),
                  ColumnSeries<ChartData, String>(
                    dataSource: _chartData,
                    xValueMapper: (d, _) => d.x,
                    yValueMapper: (d, _) => d.y2,
                    color: Colors.green,
                    width: 0.45,
                    spacing: 0.25,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(4)),
                  ),
                ],
                tooltipBehavior: TooltipBehavior(
                  enable: true,
                  color: AppColors.cardBackground,
                  textStyle: const TextStyle(color: Colors.white),
                  format: '{point.x}\n{point.y} kWh',
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// SUMMARY
            Row(
              children: [
                _buildSummaryItem('Avg Daily', '13.0 kWh', Icons.trending_up),
                _buildSummaryItem('Peak', '15.2 kWh', Icons.flag),
                _buildSummaryItem('Total', '91.0 kWh', Icons.summarize),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: const [
          _LegendDot(color: AppColors.primary, label: 'Use'),
          SizedBox(width: 10),
          _LegendDot(color: Colors.green, label: 'Green'),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 18),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600),
            ),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class ChartData {
  final String x;
  final double y1;
  final double y2;

  ChartData(this.x, this.y1, this.y2);
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(color: Colors.white, fontSize: 10)),
      ],
    );
  }
}
