import 'package:flutter/material.dart';
import 'package:energy_optimizer/utils/constants.dart';

import 'package:percent_indicator/percent_indicator.dart';

class EnergyGaugeWidget extends StatelessWidget {
  final double currentConsumption;
  final double renewablePercentage;
  final double dailyCost;
  
  const EnergyGaugeWidget({
    Key? key,
    required this.currentConsumption,
    required this.renewablePercentage,
    required this.dailyCost,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.cardBackground,
            Colors.black.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Current Consumption',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
          SizedBox(height: 16),
          Stack(
            alignment: Alignment.center,
            children: [
              // Outer ring - renewable percentage
              CircularPercentIndicator(
                radius: 130,
                lineWidth: 20,
                percent: renewablePercentage / 100,
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: Colors.white.withOpacity(0.1),
                progressColor: Colors.green,
                animation: true,
                animationDuration: 1000,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${currentConsumption.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'kW',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Inner ring - consumption
              Positioned(
                child: CircularPercentIndicator(
                  radius: 85,
                  lineWidth: 12,
                  percent: currentConsumption / 5, // Assuming max 5kW
                  circularStrokeCap: CircularStrokeCap.round,
                  backgroundColor: Colors.white.withOpacity(0.1),
                  progressColor: _getConsumptionColor(currentConsumption),
                  animation: true,
                  animationDuration: 1500,
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildIndicator(
                'Renewable',
                '${renewablePercentage.toStringAsFixed(0)}%',
                Colors.green,
                Icons.eco,
              ),
              _buildIndicator(
                'Daily Cost',
                '\$${dailyCost.toStringAsFixed(2)}',
                Colors.orange,
                Icons.attach_money,
              ),
              _buildIndicator(
                'Status',
                _getStatusText(currentConsumption),
                _getStatusColor(currentConsumption),
                _getStatusIcon(currentConsumption),
              ),
            ],
          ),
          SizedBox(height: 16),
          LinearProgressIndicator(
            value: currentConsumption / 5, // Assuming max 5kW
            backgroundColor: Colors.white.withOpacity(0.1),
            color: _getConsumptionColor(currentConsumption),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '0 kW',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              Text(
                'Optimal',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '5 kW',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator(String label, String value, Color color, IconData icon) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Color _getConsumptionColor(double consumption) {
    if (consumption < 1) return Colors.green;
    if (consumption < 2) return Colors.orange;
    return Colors.red;
  }

  Color _getStatusColor(double consumption) {
    if (consumption < 1) return Colors.green;
    if (consumption < 2) return Colors.orange;
    return Colors.red;
  }

  String _getStatusText(double consumption) {
    if (consumption < 1) return 'Optimal';
    if (consumption < 2) return 'Moderate';
    return 'High';
  }

  IconData _getStatusIcon(double consumption) {
    if (consumption < 1) return Icons.check_circle;
    if (consumption < 2) return Icons.info;
    return Icons.warning;
  }
}
