class Appliance {
  final String id;
  final String name;
  final String type;
  final String room;
  final double powerRating; // in watts
  final bool isSmart;
  bool isActive;
  final double currentPower; // current power draw in watts
  final double monthlyConsumption; // kWh
  final DateTime lastUsed;
  final Map<String, dynamic> schedule;
  final String icon;

  Appliance({
    required this.id,
    required this.name,
    required this.type,
    required this.room,
    required this.powerRating,
    required this.isSmart,
    required this.isActive,
    required this.currentPower,
    required this.monthlyConsumption,
    required this.lastUsed,
    required this.schedule,
    required this.icon,
  });

  factory Appliance.fromJson(Map<String, dynamic> json) {
    return Appliance(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      room: json['room'] ?? '',
      powerRating: (json['powerRating'] ?? 0).toDouble(),
      isSmart: json['isSmart'] ?? false,
      isActive: json['isActive'] ?? false,
      currentPower: (json['currentPower'] ?? 0).toDouble(),
      monthlyConsumption: (json['monthlyConsumption'] ?? 0).toDouble(),
      lastUsed: json['lastUsed'] != null 
          ? DateTime.parse(json['lastUsed'])
          : DateTime.now(),
      schedule: Map<String, dynamic>.from(json['schedule'] ?? {}),
      icon: json['icon'] ?? 'settings',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'room': room,
      'powerRating': powerRating,
      'isSmart': isSmart,
      'isActive': isActive,
      'currentPower': currentPower,
      'monthlyConsumption': monthlyConsumption,
      'lastUsed': lastUsed.toIso8601String(),
      'schedule': schedule,
      'icon': icon,
    };
  }

  double getCurrentConsumption() {
    return currentPower / 1000; // Convert to kW
  }

  double getDailyCost(double ratePerKWh) {
    return getCurrentConsumption() * 24 * ratePerKWh;
  }
}

// Appliance types and icons
class ApplianceTypes {
  static const List<String> types = [
    'AC',
    'Heater',
    'Lights',
    'Refrigerator',
    'Washing Machine',
    'TV',
    'Computer',
    'Oven',
    'Microwave',
    'Water Heater',
    'Solar Panel',
    'Battery',
    'Charger',
    'Other',
  ];

  static const Map<String, String> icons = {
    'AC': 'ac_unit',
    'Heater': 'heat',
    'Lights': 'lightbulb',
    'Refrigerator': 'kitchen',
    'Washing Machine': 'local_laundry_service',
    'TV': 'tv',
    'Computer': 'computer',
    'Oven': 'kitchen',
    'Microwave': 'microwave',
    'Water Heater': 'water',
    'Solar Panel': 'solar_power',
    'Battery': 'battery_full',
    'Charger': 'battery_charging_full',
    'Other': 'power',
  };
}
