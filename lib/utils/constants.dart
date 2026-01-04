import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0066CC);
  static const Color secondary = Color(0xFF00CC88);
  static const Color accent = Color(0xFFFF6B6B);
  static const Color background = Color(0xFF0A0E21);
  static const Color cardBackground = Color(0xFF1D1F33);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color success = Color(0xFF00C853);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
}

class AppStrings {
  static const String appName = 'Energy Optimizer';
  static const String tagline = 'Smart Energy Management';
  
  static const String dashboard = 'Dashboard';
  static const String appliances = 'Appliances';
  static const String analytics = 'Analytics';
  static const String schedule = 'Schedule';
  static const String settings = 'Settings';
  
  static const String welcome = 'Welcome back!';
  static const String currentConsumption = 'Current Consumption';
  static const String renewableEnergy = 'Renewable Energy';
  static const String costSavings = 'Cost Savings';
  static const String carbonFootprint = 'Carbon Footprint';
  
  static const String today = 'Today';
  static const String week = 'This Week';
  static const String month = 'This Month';
  static const String year = 'This Year';
  
  static const String addAppliance = 'Add Appliance';
  static const String editAppliance = 'Edit Appliance';
  static const String deleteAppliance = 'Delete Appliance';
  
  static const String aiRecommendations = 'AI Recommendations';
  static const String smartOptimization = 'Smart Optimization';
  static const String peakHours = 'Peak Hours';
  static const String offPeakHours = 'Off-Peak Hours';
  
  static const String saveChanges = 'Save Changes';
  static const String cancel = 'Cancel';
  static const String apply = 'Apply';
  static const String dismiss = 'Dismiss';
  
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String retry = 'Retry';
  static const String success = 'Success';
  
  static const String temperature = 'Temperature';
  static const String humidity = 'Humidity';
  static const String lighting = 'Lighting';
  static const String budget = 'Budget';
}

class AppDimens {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingExtraLarge = 32.0;
  
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 20.0;
  static const double borderRadiusExtraLarge = 30.0;
  
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeExtraLarge = 48.0;
  
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeExtraLarge = 20.0;
  static const double fontSizeTitle = 24.0;
  static const double fontSizeHeadline = 32.0;
}

class AppAssets {
  static const String logo = 'assets/images/logo.png';
  static const String dashboardIcon = 'assets/icons/dashboard.png';
  static const String appliancesIcon = 'assets/icons/appliances.png';
  static const String analyticsIcon = 'assets/icons/analytics.png';
  static const String scheduleIcon = 'assets/icons/schedule.png';
  static const String settingsIcon = 'assets/icons/settings.png';
}

class ApiEndpoints {
  static const String baseUrl = 'https://api.energyoptimizer.com';
  static const String energyData = '$baseUrl/energy-data';
  static const String appliances = '$baseUrl/appliances';
  static const String recommendations = '$baseUrl/recommendations';
  static const String optimize = '$baseUrl/optimize';
  static const String predict = '$baseUrl/predict';
  
  static const String weatherApi = 'https://api.weatherapi.com/v1/current.json';
  static const String energyPricesApi = 'https://api.energy-prices.com/latest';
}

class AppConfig {
  static const double energyPricePerKWh = 0.15; // USD per kWh
  static const double carbonPerKWh = 0.5; // kg CO2 per kWh
  static const double peakHourPriceMultiplier = 1.5;
  static const List<int> peakHours = [18, 19, 20, 21]; // 6 PM - 9 PM
  
  static const double maxPowerConsumption = 5.0; // kW
  static const double batteryCapacity = 10.0; // kWh
  static const double solarCapacity = 4.0; // kW
}
