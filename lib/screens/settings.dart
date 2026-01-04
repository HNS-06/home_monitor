import 'package:flutter/material.dart';
import 'package:energy_optimizer/models/user_preferences.dart';
import 'package:energy_optimizer/utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late UserPreferences _preferences;
  bool _isLoading = true;
  String? _userName;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    // Simulate loading
    await Future.delayed(Duration(seconds: 1));

    _preferences = UserPreferences.defaultSettings();
    _userName = 'Demo User';

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _editProfile() async {
    final TextEditingController nameController = TextEditingController(text: _userName);

    final result = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: Text(
            'Edit Profile',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            controller: nameController,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: 'Full Name',
              labelStyle: TextStyle(color: Colors.white70),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white70),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.primary),
              ),
            ),
            cursorColor: AppColors.primary,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(nameController.text.trim()),
              child: Text(
                'Save',
                style: TextStyle(color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );

    if (result != null && result.isNotEmpty && result != _userName) {
      setState(() {
        _isLoading = true;
      });

      try {
        // Simulate API call
        await Future.delayed(Duration(seconds: 1));
        setState(() {
          _userName = result;
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update profile: $e'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildProfileSection() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person, color: Colors.white, size: 30),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _userName ?? 'User',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'demo@example.com',
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _editProfile,
            icon: Icon(Icons.edit, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceCard({
    required String title,
    required String subtitle,
    required Widget control,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          control,
        ],
      ),
    );
  }

  Widget _buildGoalSelector() {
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
          Text(
            'Optimization Goal',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildGoalChip('Maximize Savings', 'savings'),
              _buildGoalChip('Maximize Comfort', 'comfort'),
              _buildGoalChip('Environmental', 'environment'),
              _buildGoalChip('Balanced', 'balanced'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGoalChip(String label, String value) {
    final bool isSelected = _preferences.optimizationGoal == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _preferences = _preferences.copyWith(optimizationGoal: value);
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : AppColors.primary.withOpacity(0.5),
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.45),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.primary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildRoomPreferences() {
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
                'Room Preferences',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Navigate to room settings
                },
                icon: Icon(Icons.home, color: AppColors.primary),
              ),
            ],
          ),
          SizedBox(height: 20),
          _buildRoomSetting('Living Room', 22.0, 80),
          _buildRoomSetting('Bedroom', 20.0, 30),
          _buildRoomSetting('Kitchen', 23.0, 90),
          _buildRoomSetting('Bathroom', 24.0, 100),
        ],
      ),
    );
  }

  Widget _buildRoomSetting(String room, double temp, int light) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(Icons.room, color: AppColors.primary),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              room,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
          Row(
            children: [
              Icon(Icons.thermostat, color: AppColors.primary, size: 16),
              SizedBox(width: 4),
              Text(
                '${temp}°C',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 16),
              Icon(Icons.lightbulb, color: AppColors.primary, size: 16),
              SizedBox(width: 4),
              Text(
                '$light%',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(width: 16),
          IconButton(
            onPressed: () {
              // Edit room settings
            },
            icon: Icon(Icons.edit, color: AppColors.primary, size: 20),
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationSettings() {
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
          Text(
            'Notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),
          _buildNotificationItem(
            'Energy Alerts',
            'High usage notifications',
            true,
          ),
          _buildNotificationItem(
            'Savings Tips',
            'AI recommendations',
            true,
          ),
          _buildNotificationItem(
            'Schedule Reminders',
            'Appliance schedule updates',
            true,
          ),
          _buildNotificationItem(
            'Maintenance',
            'Appliance health alerts',
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(String title, String subtitle, bool value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: (newValue) {
              // Handle notification toggle
            },
            activeColor: AppColors.primary,
            activeTrackColor: AppColors.primary.withOpacity(0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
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
          Text(
            'About Energy Optimizer',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Version 1.0.0',
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '© 2024 Energy Optimizer Inc.',
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'AI-powered energy management system',
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Open privacy policy
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              side: BorderSide(color: AppColors.primary, width: 2),
              minimumSize: Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: Text(
              'Privacy Policy',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Settings',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _loadPreferences,
        backgroundColor: AppColors.background,
        color: AppColors.primary,
        child: ListView(
          physics: BouncingScrollPhysics(),
          children: [
            SizedBox(height: 16),
            _buildProfileSection(),
            _buildPreferenceCard(
              title: 'Auto Optimization',
              subtitle: 'Automatically adjust settings for savings',
              control: Switch(
                value: _preferences.autoOptimization,
                onChanged: (value) {
                  setState(() {
                    _preferences = _preferences.copyWith(autoOptimization: value);
                  });
                },
                activeColor: AppColors.primary,
                activeTrackColor: AppColors.primary.withOpacity(0.5),
              ),
            ),
            _buildPreferenceCard(
              title: 'Eco Mode',
              subtitle: 'Maximize energy savings',
              control: Switch(
                value: _preferences.ecoMode,
                onChanged: (value) {
                  setState(() {
                    _preferences = _preferences.copyWith(ecoMode: value);
                  });
                },
                activeColor: AppColors.primary,
                activeTrackColor: AppColors.primary.withOpacity(0.5),
              ),
            ),
            _buildPreferenceCard(
              title: 'Monthly Budget',
              subtitle: '\$${_preferences.monthlyBudget.toStringAsFixed(2)}',
              control: Container(
                width: 100,
                child: Slider(
                  value: _preferences.monthlyBudget,
                  min: 50,
                  max: 500,
                  divisions: 9,
                  label: '\$${_preferences.monthlyBudget.toStringAsFixed(2)}',
                  onChanged: (value) {
                    setState(() {
                      _preferences = _preferences.copyWith(monthlyBudget: value);
                    });
                  },
                  activeColor: AppColors.primary,
                  inactiveColor: Colors.white30,
                  thumbColor: Colors.white,
                ),
              ),
            ),
            _buildGoalSelector(),
            _buildRoomPreferences(),
            _buildNotificationSettings(),
            _buildAboutSection(),
            SizedBox(height: 32),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: () {
                  _resetToDefault();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.withOpacity(0.2),
                  foregroundColor: Colors.red,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  'Reset to Default',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text('Reset Demo Data'),
                        content: Text('This will reset all demo data to default values.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Demo data reset!')),
                              );
                            },
                            child: Text('Reset'),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.withOpacity(0.2),
                  foregroundColor: Colors.orange,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  'Reset Demo Data',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _resetToDefault() {
    setState(() {
      _preferences = UserPreferences.defaultSettings();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Settings reset to default'),
        backgroundColor: AppColors.primary,
      ),
    );
  }
}