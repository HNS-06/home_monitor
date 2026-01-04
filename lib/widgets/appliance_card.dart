import 'package:flutter/material.dart';
import 'package:energy_optimizer/models/appliance.dart';
import 'package:energy_optimizer/utils/constants.dart';


class ApplianceCard extends StatelessWidget {
  final Appliance appliance;
  final VoidCallback? onTap;
  
  const ApplianceCard({
    Key? key,
    required this.appliance,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _getApplianceColor(appliance.type).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      _getApplianceIcon(appliance.icon),
                      color: _getApplianceColor(appliance.type),
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              appliance.name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: appliance.isActive 
                                    ? Colors.green.withOpacity(0.2)
                                    : Colors.red.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                appliance.isActive ? 'ON' : 'OFF',
                                style: TextStyle(
                                  color: appliance.isActive ? Colors.green : Colors.red,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          '${appliance.room} • ${appliance.type}',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoItem(
                    'Power',
                    '${appliance.currentPower}W',
                    Icons.bolt,
                    Colors.yellow,
                  ),
                  _buildInfoItem(
                    'Monthly',
                    '${appliance.monthlyConsumption}kWh',
                    Icons.trending_up,
                    Colors.blue,
                  ),
                  _buildInfoItem(
                    'Cost',
                    '\$${(appliance.getDailyCost(0.15)).toStringAsFixed(2)}/day',
                    Icons.attach_money,
                    Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 14),
            SizedBox(width: 4),
            Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Color _getApplianceColor(String type) {
    switch (type.toLowerCase()) {
      case 'ac':
      case 'cooling':
        return Colors.blue;
      case 'heater':
      case 'heating':
        return Colors.red;
      case 'lights':
      case 'lighting':
        return Colors.yellow;
      case 'solar panel':
      case 'renewable':
        return Colors.green;
      case 'battery':
      case 'storage':
        return Colors.orange;
      case 'tv':
      case 'entertainment':
        return Colors.purple;
      default:
        return AppColors.primary;
    }
  }

  IconData _getApplianceIcon(String iconName) {
    switch (iconName) {
      case 'ac_unit':
        return Icons.ac_unit;
      case 'heat':
        return Icons.heat_pump;
      case 'lightbulb':
        return Icons.lightbulb;
      case 'kitchen':
        return Icons.kitchen;
      case 'local_laundry_service':
        return Icons.local_laundry_service;
      case 'tv':
        return Icons.tv;
      case 'computer':
        return Icons.computer;
      case 'oven_gen':
        return Icons.kitchen;
      case 'microwave':
        return Icons.microwave;
      case 'water':
        return Icons.water;
      case 'solar_power':
        return Icons.solar_power;
      case 'battery_full':
        return Icons.battery_full;
      case 'battery_charging_full':
        return Icons.battery_charging_full;
      default:
        return Icons.power;
    }
  }
}
