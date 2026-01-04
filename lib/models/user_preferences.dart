class UserPreferences {
  final double preferredTemperature; // °C
  final double preferredHumidity; // percentage
  final double lightingLevel; // percentage
  final double monthlyBudget; // USD
  final bool ecoMode;
  final bool autoOptimization;
  final bool notificationsEnabled;
  final List<String> peakHours; // e.g., ["18:00", "21:00"]
  final Map<String, dynamic> roomPreferences;
  final String optimizationGoal; // "savings", "comfort", "environment"

  UserPreferences({
    required this.preferredTemperature,
    required this.preferredHumidity,
    required this.lightingLevel,
    required this.monthlyBudget,
    required this.ecoMode,
    required this.autoOptimization,
    required this.notificationsEnabled,
    required this.peakHours,
    required this.roomPreferences,
    required this.optimizationGoal,
  });

  factory UserPreferences.defaultSettings() {
    return UserPreferences(
      preferredTemperature: 22.0,
      preferredHumidity: 50.0,
      lightingLevel: 80.0,
      monthlyBudget: 150.0,
      ecoMode: true,
      autoOptimization: true,
      notificationsEnabled: true,
      peakHours: ["18:00", "21:00"],
      roomPreferences: {
        'living_room': {'temp': 22.0, 'light': 80},
        'bedroom': {'temp': 20.0, 'light': 30},
        'kitchen': {'temp': 23.0, 'light': 90},
        'bathroom': {'temp': 24.0, 'light': 100},
      },
      optimizationGoal: 'savings',
    );
  }

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      preferredTemperature: (json['preferredTemperature'] ?? 22.0).toDouble(),
      preferredHumidity: (json['preferredHumidity'] ?? 50.0).toDouble(),
      lightingLevel: (json['lightingLevel'] ?? 80.0).toDouble(),
      monthlyBudget: (json['monthlyBudget'] ?? 150.0).toDouble(),
      ecoMode: json['ecoMode'] ?? true,
      autoOptimization: json['autoOptimization'] ?? true,
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      peakHours: List<String>.from(json['peakHours'] ?? ["18:00", "21:00"]),
      roomPreferences: Map<String, dynamic>.from(json['roomPreferences'] ?? {}),
      optimizationGoal: json['optimizationGoal'] ?? 'savings',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'preferredTemperature': preferredTemperature,
      'preferredHumidity': preferredHumidity,
      'lightingLevel': lightingLevel,
      'monthlyBudget': monthlyBudget,
      'ecoMode': ecoMode,
      'autoOptimization': autoOptimization,
      'notificationsEnabled': notificationsEnabled,
      'peakHours': peakHours,
      'roomPreferences': roomPreferences,
      'optimizationGoal': optimizationGoal,
    };
  }

  UserPreferences copyWith({
    double? preferredTemperature,
    double? preferredHumidity,
    double? lightingLevel,
    double? monthlyBudget,
    bool? ecoMode,
    bool? autoOptimization,
    bool? notificationsEnabled,
    List<String>? peakHours,
    Map<String, dynamic>? roomPreferences,
    String? optimizationGoal,
  }) {
    return UserPreferences(
      preferredTemperature: preferredTemperature ?? this.preferredTemperature,
      preferredHumidity: preferredHumidity ?? this.preferredHumidity,
      lightingLevel: lightingLevel ?? this.lightingLevel,
      monthlyBudget: monthlyBudget ?? this.monthlyBudget,
      ecoMode: ecoMode ?? this.ecoMode,
      autoOptimization: autoOptimization ?? this.autoOptimization,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      peakHours: peakHours ?? this.peakHours,
      roomPreferences: roomPreferences ?? this.roomPreferences,
      optimizationGoal: optimizationGoal ?? this.optimizationGoal,
    );
  }
}

class AIRecommendation {
  final String id;
  final String title;
  final String description;
  final String type; // "savings", "comfort", "maintenance", "schedule"
  final double potentialSavings; // USD
  final double impactScore; // 0-100
  final DateTime timestamp;
  final bool isApplied;
  final List<String> affectedAppliances;

  AIRecommendation({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.potentialSavings,
    required this.impactScore,
    required this.timestamp,
    required this.isApplied,
    required this.affectedAppliances,
  });
}
