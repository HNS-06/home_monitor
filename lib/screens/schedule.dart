import 'package:flutter/material.dart';
import 'package:energy_optimizer/utils/constants.dart';

import 'package:intl/intl.dart';

class ScheduleScreen extends StatefulWidget {
  @override
  _ScheduleScreenState createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  List<ScheduleItem> _schedules = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSchedules();
  }

  Future<void> _loadSchedules() async {
    await Future.delayed(Duration(seconds: 1));
    
    setState(() {
      _schedules = [
        ScheduleItem(
          id: '1',
          applianceName: 'Living Room AC',
          startTime: TimeOfDay(hour: 18, minute: 0),
          endTime: TimeOfDay(hour: 23, minute: 0),
          days: [1, 2, 3, 4, 5], // Weekdays
          isActive: true,
          powerLimit: 1000,
        ),
        ScheduleItem(
          id: '2',
          applianceName: 'Water Heater',
          startTime: TimeOfDay(hour: 7, minute: 0),
          endTime: TimeOfDay(hour: 9, minute: 0),
          days: [1, 2, 3, 4, 5, 6, 7], // Every day
          isActive: true,
          powerLimit: 1500,
        ),
        ScheduleItem(
          id: '3',
          applianceName: 'Smart Lights',
          startTime: TimeOfDay(hour: 18, minute: 30),
          endTime: TimeOfDay(hour: 22, minute: 30),
          days: [1, 2, 3, 4, 5, 6, 7],
          isActive: true,
          powerLimit: 200,
        ),
        ScheduleItem(
          id: '4',
          applianceName: 'EV Charger',
          startTime: TimeOfDay(hour: 2, minute: 0),
          endTime: TimeOfDay(hour: 8, minute: 0),
          days: [1, 2, 3, 4, 5],
          isActive: true,
          powerLimit: 3000,
        ),
      ];
      _isLoading = false;
    });
  }

  Widget _buildScheduleCard(ScheduleItem schedule) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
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
                    color: AppColors.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Icon(Icons.schedule, color: AppColors.primary, size: 24),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        schedule.applianceName,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${_formatTime(schedule.startTime)} - ${_formatTime(schedule.endTime)}',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: schedule.isActive,
                  onChanged: (value) {
                    setState(() {
                      schedule.isActive = value;
                    });
                  },
                  activeColor: AppColors.primary,
                  activeTrackColor: AppColors.primary.withOpacity(0.5),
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
                Row(
                  children: [
                    Icon(Icons.calendar_today, color: AppColors.primary, size: 16),
                    SizedBox(width: 8),
                    Text(
                      _formatDays(schedule.days),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.bolt, color: Colors.yellow, size: 16),
                    SizedBox(width: 8),
                    Text(
                      '${schedule.powerLimit}W limit',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Timeline',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Expand timeline view
                },
                icon: Icon(Icons.expand_more, color: AppColors.primary),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 24,
              itemBuilder: (context, hour) {
                final isPeakHour = hour >= 18 && hour <= 21;
                final hasSchedule = _schedules.any((schedule) {
                  return schedule.startTime.hour <= hour && 
                         schedule.endTime.hour > hour;
                });
                
                return Container(
                  width: 60,
                  margin: EdgeInsets.only(right: 8),
                  child: Column(
                    children: [
                      Text(
                        '${hour.toString().padLeft(2, '0')}:00',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: hasSchedule 
                                ? AppColors.primary.withOpacity(0.8)
                                : isPeakHour
                                    ? Colors.red.withOpacity(0.6)
                                    : Colors.green.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: hasSchedule 
                                  ? AppColors.primary 
                                  : Colors.white30,
                              width: 1,
                            ),
                          ),
                          child: Center(
                            child: hasSchedule
                                ? Icon(Icons.check, color: Colors.white, size: 20)
                                : Icon(
                                    isPeakHour ? Icons.warning : Icons.check_circle_outline,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        isPeakHour ? 'PEAK' : 'OFF-PEAK',
                        style: TextStyle(
                          color: isPeakHour ? Colors.red : Colors.green,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmartOptimization() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Smart Optimization',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Show optimization settings
                },
                icon: Icon(Icons.auto_awesome, color: AppColors.primary),
              ),
            ],
          ),
          SizedBox(height: 20),
          _buildOptimizationOption(
            'AI-Powered Scheduling',
            'Automatically adjust schedules based on usage patterns',
            true,
          ),
          SizedBox(height: 16),
          _buildOptimizationOption(
            'Peak Avoidance',
            'Shift usage to off-peak hours automatically',
            true,
          ),
          SizedBox(height: 16),
          _buildOptimizationOption(
            'Weather Adaptation',
            'Adjust HVAC based on weather forecast',
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildOptimizationOption(String title, String subtitle, bool value) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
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
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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
              // Handle optimization toggle
            },
            activeColor: AppColors.primary,
            activeTrackColor: AppColors.primary.withOpacity(0.5),
          ),
        ],
      ),
    );
  }

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('h:mm a').format(dt);
  }

  String _formatDays(List<int> days) {
    if (days.length == 7) return 'Every day';
    if (days.length == 5 && 
        days.contains(1) && 
        days.contains(2) && 
        days.contains(3) && 
        days.contains(4) && 
        days.contains(5)) return 'Weekdays';
    if (days.length == 2 && 
        days.contains(6) && 
        days.contains(7)) return 'Weekends';
    
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days.map((day) => dayNames[day - 1]).join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Schedule',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Filter or sort schedules
            },
            icon: Icon(Icons.filter_list, color: Colors.white),
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : RefreshIndicator(
              onRefresh: _loadSchedules,
              backgroundColor: AppColors.background,
              color: AppColors.primary,
              child: ListView(
                physics: BouncingScrollPhysics(),
                children: [
                  SizedBox(height: 16),
                  _buildTimeline(),
                  SizedBox(height: 16),
                  _buildSmartOptimization(),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Active Schedules',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${_schedules.length} schedules',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ..._schedules.map(_buildScheduleCard).toList(),
                  SizedBox(height: 80), // Extra space for FAB
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNewSchedule,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: Icon(Icons.add, size: 24),
        label: Text(
          'New Schedule',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 8,
      ),
    );
  }

  void _addNewSchedule() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(
            top: 16,
            left: 24,
            right: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white30,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'New Schedule',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, color: Colors.white70),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildFormField('Appliance'),
                      SizedBox(height: 20),
                      _buildTimeField('Start Time'),
                      SizedBox(height: 20),
                      _buildTimeField('End Time'),
                      SizedBox(height: 20),
                      _buildDaysSelector(),
                      SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Schedule created successfully'),
                                backgroundColor: AppColors.primary,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                            shadowColor: AppColors.primary.withOpacity(0.5),
                          ),
                          child: Text(
                            'CREATE SCHEDULE',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFormField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white30,
              width: 1,
            ),
          ),
          child: TextField(
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              hintText: 'Select appliance',
              hintStyle: TextStyle(
                color: Colors.white54,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white30,
              width: 1,
            ),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16),
            title: Text(
              'Select time',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            trailing: Icon(Icons.access_time, color: AppColors.primary, size: 24),
            onTap: () async {
              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
                builder: (context, child) {
                  return Theme(
                    data: ThemeData.dark(),
                    child: child!,
                  );
                },
              );
              if (time != null) {
                // Handle time selection
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDaysSelector() {
    final days = [
      {'name': 'Mon', 'value': 1, 'selected': true},
      {'name': 'Tue', 'value': 2, 'selected': true},
      {'name': 'Wed', 'value': 3, 'selected': true},
      {'name': 'Thu', 'value': 4, 'selected': true},
      {'name': 'Fri', 'value': 5, 'selected': true},
      {'name': 'Sat', 'value': 6, 'selected': false},
      {'name': 'Sun', 'value': 7, 'selected': false},
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Days',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white30,
              width: 1,
            ),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: days.map((day) {
              final isSelected = day['selected'] as bool;
              return GestureDetector(
                onTap: () {
                  // Toggle day selection
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? AppColors.primary 
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected 
                          ? AppColors.primary 
                          : Colors.white30,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    day['name'] as String,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class ScheduleItem {
  final String id;
  final String applianceName;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final List<int> days; // 1-7 where 1=Monday, 7=Sunday
  bool isActive;
  final double powerLimit;

  ScheduleItem({
    required this.id,
    required this.applianceName,
    required this.startTime,
    required this.endTime,
    required this.days,
    required this.isActive,
    required this.powerLimit,
  });
}
