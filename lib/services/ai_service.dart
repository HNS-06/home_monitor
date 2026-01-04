import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:energy_optimizer/models/energy_data.dart';
import 'package:energy_optimizer/models/appliance.dart';
import 'package:energy_optimizer/models/user_preferences.dart';

class AIService {
  static const String _baseUrl = 'https://your-ai-server.com/api';
  
  Future<Map<String, dynamic>> getOptimizationRecommendations(
    List<EnergyData> energyHistory,
    List<Appliance> appliances,
    UserPreferences preferences,
    String weatherData,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/optimize'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'energy_history': energyHistory.map((e) => e.toJson()).toList(),
          'appliances': appliances.map((a) => a.toJson()).toList(),
          'preferences': preferences.toJson(),
          'weather': weatherData,
          'timestamp': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to get optimization recommendations');
      }
    } catch (e) {
      print('AI Service Error: $e');
      return _getFallbackRecommendations();
    }
  }

  Future<Map<String, dynamic>> predictConsumption(
    List<EnergyData> history,
    String weatherForecast,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/predict'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'history': history.map((e) => e.toJson()).toList(),
          'weather_forecast': weatherForecast,
        }),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to predict consumption');
      }
    } catch (e) {
      print('Prediction Error: $e');
      return _getFallbackPrediction();
    }
  }

  Future<Map<String, dynamic>> analyzeSavingsPotential(
    EnergyData currentData,
    List<Appliance> appliances,
    UserPreferences preferences,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/analyze'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'current_data': currentData.toJson(),
          'appliances': appliances.map((a) => a.toJson()).toList(),
          'preferences': preferences.toJson(),
        }),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to analyze savings potential');
      }
    } catch (e) {
      print('Analysis Error: $e');
      return _getFallbackAnalysis();
    }
  }

  Future<Map<String, dynamic>> optimizeSchedule(
    List<Appliance> appliances,
    UserPreferences preferences,
    Map<String, double> energyPrices,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/schedule'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'appliances': appliances.map((a) => a.toJson()).toList(),
          'preferences': preferences.toJson(),
          'energy_prices': energyPrices,
        }),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to optimize schedule');
      }
    } catch (e) {
      print('Schedule Optimization Error: $e');
      return _getFallbackSchedule();
    }
  }

  // Fallback methods for when AI server is unavailable
  Map<String, dynamic> _getFallbackRecommendations() {
    return {
      'recommendations': [
        {
          'id': '1',
          'title': 'Shift AC usage',
          'description': 'Move AC usage to off-peak hours (10 PM - 6 AM)',
          'type': 'savings',
          'potential_savings': 8.5,
          'impact_score': 85,
          'affected_appliances': ['ac_1'],
        },
        {
          'id': '2',
          'title': 'Optimize lighting',
          'description': 'Use natural light during daytime',
          'type': 'savings',
          'potential_savings': 3.2,
          'impact_score': 70,
          'affected_appliances': ['lights_1'],
        },
      ],
    };
  }

  Map<String, dynamic> _getFallbackPrediction() {
    final now = DateTime.now();
    final hour = now.hour;
    
    // Simple prediction based on time of day
    double predictedConsumption;
    if (hour >= 6 && hour < 9) {
      predictedConsumption = 1.2; // Morning peak
    } else if (hour >= 9 && hour < 17) {
      predictedConsumption = 0.8; // Daytime
    } else if (hour >= 17 && hour < 22) {
      predictedConsumption = 1.5; // Evening peak
    } else {
      predictedConsumption = 0.5; // Night
    }
    
    return {
      'predicted_consumption': predictedConsumption,
      'confidence': 0.75,
      'peak_hours': [18, 19, 20],
      'recommended_actions': [
        'Reduce AC usage during peak hours',
        'Delay non-essential appliance usage',
      ],
    };
  }

  Map<String, dynamic> _getFallbackAnalysis() {
    return {
      'potential_savings': 45.80,
      'savings_breakdown': [
        {'category': 'AC Optimization', 'amount': 18.5, 'percentage': 40},
        {'category': 'Peak Shifting', 'amount': 12.3, 'percentage': 27},
        {'category': 'Light Automation', 'amount': 8.2, 'percentage': 18},
        {'category': 'Standby Power', 'amount': 6.8, 'percentage': 15},
      ],
      'carbon_reduction': 25.5, // kg
      'payback_period': 18, // months
    };
  }

  Map<String, dynamic> _getFallbackSchedule() {
    return {
      'optimized_schedule': {
        'ac_1': {
          'start': '22:00',
          'end': '06:00',
          'power_limit': 1000,
          'estimated_savings': 8.5,
        },
        'washer_1': {
          'start': '02:00',
          'end': '04:00',
          'power_limit': 500,
          'estimated_savings': 2.3,
        },
        'heater_1': {
          'start': '07:00',
          'end': '09:00',
          'power_limit': 1500,
          'estimated_savings': 4.2,
        },
      },
      'total_savings': 15.0,
    };
  }

  // Calculate simple optimizations locally
  List<Map<String, dynamic>> calculateSimpleOptimizations(
    List<Appliance> appliances,
    UserPreferences preferences,
  ) {
    final optimizations = <Map<String, dynamic>>[];
    
    for (final appliance in appliances) {
      if (appliance.isActive && appliance.powerRating > 500) {
        final savings = appliance.currentPower * 0.0001 * 24; // Simple formula
        if (savings > 1.0) {
          optimizations.add({
            'appliance_id': appliance.id,
            'appliance_name': appliance.name,
            'recommendation': 'Consider reducing usage during peak hours',
            'potential_savings': savings,
            'type': 'usage_reduction',
          });
        }
      }
    }
    
    return optimizations;
  }

  // Get energy prices from API
  Future<Map<String, double>> getEnergyPrices() async {
    try {
      final response = await http.get(
        Uri.parse('https://api.energy-prices.com/latest'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Map<String, double>.from(data['prices']);
      } else {
        return _getDefaultEnergyPrices();
      }
    } catch (e) {
      print('Energy Prices API Error: $e');
      return _getDefaultEnergyPrices();
    }
  }

  Map<String, double> _getDefaultEnergyPrices() {
    return {
      'peak': 0.25, // $ per kWh
      'off_peak': 0.12, // $ per kWh
      'shoulder': 0.18, // $ per kWh
    };
  }

  // Get weather data
  Future<String> getWeatherData() async {
    try {
      final response = await http.get(
        Uri.parse('https://api.weather.com/current'),
      );
      
      if (response.statusCode == 200) {
        return response.body;
      } else {
        return '{"temperature": 22, "humidity": 50, "condition": "clear"}';
      }
    } catch (e) {
      print('Weather API Error: $e');
      return '{"temperature": 22, "humidity": 50, "condition": "clear"}';
    }
  }
}
