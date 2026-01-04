class EnergyData {
  final DateTime timestamp;
  final double totalConsumption; // kWh
  final double renewableProduction; // kWh
  final double gridEnergy; // kWh
  final double batteryLevel; // percentage
  final double estimatedCost; // USD
  final Map<String, double> applianceBreakdown;
  final double carbonEmission; // kg CO2
  final double savingsPotential; // percentage

  EnergyData({
    required this.timestamp,
    required this.totalConsumption,
    required this.renewableProduction,
    required this.gridEnergy,
    required this.batteryLevel,
    required this.estimatedCost,
    required this.applianceBreakdown,
    required this.carbonEmission,
    required this.savingsPotential,
  });

  factory EnergyData.fromJson(Map<String, dynamic> json) {
    return EnergyData(
      timestamp: DateTime.parse(json['timestamp']),
      totalConsumption: (json['totalConsumption'] ?? 0).toDouble(),
      renewableProduction: (json['renewableProduction'] ?? 0).toDouble(),
      gridEnergy: (json['gridEnergy'] ?? 0).toDouble(),
      batteryLevel: (json['batteryLevel'] ?? 0).toDouble(),
      estimatedCost: (json['estimatedCost'] ?? 0).toDouble(),
      applianceBreakdown: Map<String, double>.from(
          (json['applianceBreakdown'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, (value ?? 0).toDouble()),
      )),
      carbonEmission: (json['carbonEmission'] ?? 0).toDouble(),
      savingsPotential: (json['savingsPotential'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timestamp': timestamp.toIso8601String(),
      'totalConsumption': totalConsumption,
      'renewableProduction': renewableProduction,
      'gridEnergy': gridEnergy,
      'batteryLevel': batteryLevel,
      'estimatedCost': estimatedCost,
      'applianceBreakdown': applianceBreakdown,
      'carbonEmission': carbonEmission,
      'savingsPotential': savingsPotential,
    };
  }

  double getRenewablePercentage() {
    if (totalConsumption == 0) return 0;
    final renewableUsed = renewableProduction > totalConsumption 
        ? totalConsumption 
        : renewableProduction;
    return (renewableUsed / totalConsumption) * 100;
  }

  double getCostPerHour(double ratePerKWh) {
    return totalConsumption * ratePerKWh;
  }
}

class EnergySummary {
  final double todayConsumption;
  final double todayCost;
  final double monthlyConsumption;
  final double monthlyCost;
  final double averageDailyConsumption;
  final double peakConsumption;
  final double renewablePercentage;
  final double carbonSaved; // kg CO2
  final double totalSavings; // USD

  EnergySummary({
    required this.todayConsumption,
    required this.todayCost,
    required this.monthlyConsumption,
    required this.monthlyCost,
    required this.averageDailyConsumption,
    required this.peakConsumption,
    required this.renewablePercentage,
    required this.carbonSaved,
    required this.totalSavings,
  });
}
