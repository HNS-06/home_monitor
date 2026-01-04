import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:energy_optimizer/utils/constants.dart';

class Helpers {
  static String formatCurrency(double amount) {
    return NumberFormat.currency(symbol: '\$', decimalDigits: 2).format(amount);
  }

  static String formatNumber(double number, {int decimalDigits = 1}) {
    return NumberFormat('#,##0.${'0' * decimalDigits}').format(number);
  }

  static String formatDateTime(DateTime dateTime, {bool includeTime = true}) {
    if (includeTime) {
      return DateFormat('MMM d, yyyy - h:mm a').format(dateTime);
    }
    return DateFormat('MMM d, yyyy').format(dateTime);
  }

  static String formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('h:mm a').format(dt);
  }

  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  static double calculateCost(double kWh, {bool isPeakHour = false}) {
    double rate = AppConfig.energyPricePerKWh;
    if (isPeakHour) {
      rate *= AppConfig.peakHourPriceMultiplier;
    }
    return kWh * rate;
  }

  static double calculateCarbon(double kWh) {
    return kWh * AppConfig.carbonPerKWh;
  }

  static String getEnergyLevel(double consumption) {
    if (consumption < 1) return 'Low';
    if (consumption < 2) return 'Moderate';
    if (consumption < 3) return 'High';
    return 'Very High';
  }

  static Color getEnergyColor(double consumption) {
    final max = AppConfig.maxPowerConsumption;
    final percentage = consumption / max;
    
    if (percentage < 0.3) return Colors.green;
    if (percentage < 0.6) return Colors.orange;
    return Colors.red;
  }

  static String getSavingsMessage(double savingsPercentage) {
    if (savingsPercentage > 30) {
      return 'Excellent! You\'re saving a lot of energy.';
    } else if (savingsPercentage > 15) {
      return 'Good job! You\'re saving energy.';
    } else if (savingsPercentage > 0) {
      return 'You\'re saving some energy.';
    } else if (savingsPercentage == 0) {
      return 'You\'re using energy efficiently.';
    } else {
      return 'Try to reduce your energy consumption.';
    }
  }

  static String getApplianceIcon(String type) {
    switch (type.toLowerCase()) {
      case 'ac':
      case 'air conditioner':
      case 'cooling':
        return 'ac_unit';
      case 'heater':
      case 'heating':
        return 'heat_pump';
      case 'lights':
      case 'lighting':
        return 'lightbulb';
      case 'refrigerator':
      case 'fridge':
        return 'kitchen';
      case 'washing machine':
      case 'washer':
        return 'local_laundry_service';
      case 'tv':
      case 'television':
        return 'tv';
      case 'computer':
      case 'laptop':
        return 'computer';
      case 'oven':
        return 'oven_gen';
      case 'microwave':
        return 'microwave';
      case 'water heater':
        return 'water';
      case 'solar panel':
        return 'solar_power';
      case 'battery':
        return 'battery_full';
      case 'charger':
        return 'battery_charging_full';
      default:
        return 'power';
    }
  }

  static String getRoomIcon(String room) {
    switch (room.toLowerCase()) {
      case 'living room':
        return 'weekend';
      case 'bedroom':
        return 'bed';
      case 'kitchen':
        return 'kitchen';
      case 'bathroom':
        return 'bathtub';
      case 'garage':
        return 'garage';
      case 'laundry':
        return 'local_laundry_service';
      case 'office':
        return 'work';
      default:
        return 'home';
    }
  }

  static String getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'sunny':
      case 'clear':
        return 'wb_sunny';
      case 'cloudy':
      case 'overcast':
        return 'cloud';
      case 'rain':
      case 'drizzle':
        return 'grain';
      case 'snow':
        return 'ac_unit';
      case 'storm':
        return 'flash_on';
      default:
        return 'wb_sunny';
    }
  }

  static double calculateOptimalTemperature(double outsideTemp) {
    // Simple algorithm for optimal indoor temperature
    if (outsideTemp > 30) {
      return 24.0; // Cooler when it's hot outside
    } else if (outsideTemp < 10) {
      return 22.0; // Warmer when it's cold outside
    } else {
      return 21.0; // Moderate temperature
    }
  }

  static List<Map<String, dynamic>> generateMockEnergyData(int days) {
    final List<Map<String, dynamic>> data = [];
    final now = DateTime.now();
    
    for (int i = 0; i < days; i++) {
      final date = now.subtract(Duration(days: i));
      final hour = date.hour;
      
      // Generate realistic consumption patterns
      double baseConsumption;
      if (hour >= 6 && hour < 9) {
        baseConsumption = 1.2 + (i * 0.1); // Morning peak
      } else if (hour >= 9 && hour < 17) {
        baseConsumption = 0.8 + (i * 0.05); // Daytime
      } else if (hour >= 17 && hour < 22) {
        baseConsumption = 1.5 + (i * 0.15); // Evening peak
      } else {
        baseConsumption = 0.5 + (i * 0.02); // Night
      }
      
      // Add some randomness
      baseConsumption += (DateTime.now().millisecond % 100) / 1000;
      
      data.add({
        'timestamp': date,
        'consumption': baseConsumption,
        'renewable': baseConsumption * 0.6, // 60% renewable
        'cost': calculateCost(baseConsumption),
        'carbon': calculateCarbon(baseConsumption),
      });
    }
    
    return data;
  }

  static String getTimeOfDayGreeting() {
    final hour = DateTime.now().hour;
    
    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  static bool isPeakHour(DateTime time) {
    return AppConfig.peakHours.contains(time.hour);
  }

  static String formatPower(double watts) {
    if (watts >= 1000) {
      return '${(watts / 1000).toStringAsFixed(1)} kW';
    }
    return '${watts.toStringAsFixed(0)} W';
  }

  static double calculateEfficiency(double actual, double optimal) {
    if (optimal == 0) return 100;
    final efficiency = (optimal / actual) * 100;
    return efficiency.clamp(0, 100);
  }
}
