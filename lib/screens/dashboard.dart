import 'package:flutter/material.dart';
import 'package:energy_optimizer/widgets/energy_gauge.dart';
import 'package:energy_optimizer/widgets/appliance_card.dart';
import 'package:energy_optimizer/widgets/consumption_chart.dart';
import 'package:energy_optimizer/models/appliance.dart';
import 'package:energy_optimizer/models/energy_data.dart';
import 'package:energy_optimizer/utils/constants.dart';

import 'package:shimmer/shimmer.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  EnergyData? _currentData;
  List<Appliance> _appliances = [];
  bool _isLoading = true;
  double _currentTemperature = 22.0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      // Simulate loading delay
      await Future.delayed(Duration(milliseconds: 500));
      
      // Create mock appliances
      _appliances = [
        Appliance(
          id: '1',
          name: 'Air Conditioner',
          type: 'AC',
          room: 'Living Room',
          powerRating: 1500,
          isSmart: true,
          isActive: true,
          currentPower: 800,
          monthlyConsumption: 120,
          lastUsed: DateTime.now(),
          schedule: {'on': '18:00', 'off': '23:00'},
          icon: 'ac_unit',
        ),
        Appliance(
          id: '2',
          name: 'Refrigerator',
          type: 'Fridge',
          room: 'Kitchen',
          powerRating: 200,
          isSmart: false,
          isActive: true,
          currentPower: 150,
          monthlyConsumption: 45,
          lastUsed: DateTime.now(),
          schedule: {},
          icon: 'kitchen',
        ),
        Appliance(
          id: '3',
          name: 'Television',
          type: 'TV',
          room: 'Living Room',
          powerRating: 150,
          isSmart: true,
          isActive: false,
          currentPower: 0,
          monthlyConsumption: 25,
          lastUsed: DateTime.now().subtract(Duration(hours: 2)),
          schedule: {'on': '19:00', 'off': '22:00'},
          icon: 'tv',
        ),
      ];

      // Create mock energy data
    _currentData = EnergyData(
      timestamp: DateTime.now(),
      totalConsumption: 3.8, // kWh - realistic value fitting in 5kW gauge logic
      renewableProduction: 1.2,
      gridEnergy: 2.6,
      batteryLevel: 78,
      estimatedCost: 0.57,
      applianceBreakdown: {
        'Air Conditioner': 2.5,
        'Refrigerator': 1.0,
        'Television': 0.3,
      },
      carbonEmission: 1.2,
      savingsPotential: 15,
    );
    } catch (e) {
      debugPrint('Error loading dashboard data: $e');
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back,',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Alex',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.thermostat, color: AppColors.primary, size: 20),
                SizedBox(width: 8),
                Text(
                  '${_currentTemperature.toStringAsFixed(1)}°C',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildStatCard(
          title: 'Today\'s Usage',
          value: '${_currentData?.totalConsumption.toStringAsFixed(1) ?? "0.0"} kWh',
          subtitle: '-12% from yesterday',
          icon: Icons.bolt,
          color: AppColors.primary,
        ),
        _buildStatCard(
          title: 'Cost Savings',
          value: '\$${_currentData?.estimatedCost.toStringAsFixed(2) ?? "0.00"}',
          subtitle: 'Today\'s estimated',
          icon: Icons.savings,
          color: Colors.green,
        ),
        _buildStatCard(
          title: 'Renewable %',
          value: '${_currentData?.getRenewablePercentage().toStringAsFixed(0) ?? "0"}%',
          subtitle: 'Solar production',
          icon: Icons.eco,
          color: Colors.orange,
        ),
        _buildStatCard(
          title: 'Carbon Saved',
          value: '${_currentData?.carbonEmission.toStringAsFixed(1) ?? "0.0"} kg',
          subtitle: 'CO2 reduced',
          icon: Icons.forest,
          color: Colors.teal,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.white60,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPowerFlow() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Power Flow',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Icon(Icons.power, color: AppColors.primary),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Icon(Icons.solar_power, color: Colors.orange, size: 32),
                  SizedBox(height: 8),
                  Text(
                    'Solar',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    '${_currentData?.renewableProduction.toStringAsFixed(1) ?? "0.0"} kW',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Icon(Icons.arrow_forward, color: AppColors.primary),
              Column(
                children: [
                  Icon(Icons.home, color: Colors.blue, size: 32),
                  SizedBox(height: 8),
                  Text(
                    'Home',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    '${_currentData?.totalConsumption.toStringAsFixed(1) ?? "0.0"} kW',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Icon(Icons.arrow_forward, color: AppColors.primary),
              Column(
                children: [
                  Icon(Icons.electric_bolt, color: Colors.yellow, size: 32),
                  SizedBox(height: 8),
                  Text(
                    'Grid',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    '${_currentData?.gridEnergy.toStringAsFixed(1) ?? "0.0"} kW',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppliances() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top Appliances',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigate to appliances screen
                },
                child: Text(
                  'View All',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          ..._appliances.take(3).map((appliance) => ApplianceCard(appliance: appliance)).toList(),
        ],
      ),
    );
  }

  Widget _buildShimmerEffect() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[700]!,
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        SizedBox(height: 16),
        Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[700]!,
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        SizedBox(height: 16),
        Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[700]!,
          child: Container(
            height: 150,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: _buildShimmerEffect(),
      );
    }

    if (_currentData == null) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: _loadData,
        backgroundColor: AppColors.background,
        color: AppColors.primary,
        child: ListView(
          physics: BouncingScrollPhysics(),
          children: [
            _buildHeader(),
            SizedBox(height: 8),
            EnergyGaugeWidget(
              currentConsumption: _currentData!.totalConsumption,
              renewablePercentage: _currentData!.getRenewablePercentage(),
              dailyCost: _currentData!.estimatedCost,
            ),
            SizedBox(height: 16),
            _buildStatsGrid(),
            SizedBox(height: 16),
            _buildPowerFlow(),
            SizedBox(height: 16),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: ConsumptionChart(),
            ),
            SizedBox(height: 16),
            _buildTopAppliances(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}