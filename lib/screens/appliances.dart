import 'package:flutter/material.dart';
import 'package:energy_optimizer/widgets/appliance_card.dart';
import 'package:energy_optimizer/models/appliance.dart';
import 'package:energy_optimizer/utils/constants.dart';

class AppliancesScreen extends StatefulWidget {
  @override
  _AppliancesScreenState createState() => _AppliancesScreenState();
}

class _AppliancesScreenState extends State<AppliancesScreen> {
  List<Appliance> _appliances = [];
  List<Appliance> _filteredAppliances = [];
  String _selectedFilter = 'All';
  bool _isLoading = true;

  final List<String> _filters = ['All', 'Active', 'Inactive', 'Smart', 'High Usage'];
  final List<String> _rooms = ['All Rooms', 'Living Room', 'Kitchen', 'Bedroom', 'Bathroom'];

  @override
  void initState() {
    super.initState();
    _loadAppliances();
  }

  Future<void> _loadAppliances() async {
    // Simulate loading appliances
    await Future.delayed(Duration(seconds: 1));

    setState(() {
      _appliances = [
        Appliance(
          id: 'ac_1',
          name: 'Living Room AC',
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
          id: 'lights_1',
          name: 'Smart Lights',
          type: 'Lights',
          room: 'Living Room',
          powerRating: 300,
          isSmart: true,
          isActive: true,
          currentPower: 150,
          monthlyConsumption: 30,
          lastUsed: DateTime.now(),
          schedule: {'on': '18:00', 'off': '23:00'},
          icon: 'lightbulb',
        ),
        Appliance(
          id: 'fridge_1',
          name: 'Refrigerator',
          type: 'Refrigerator',
          room: 'Kitchen',
          powerRating: 150,
          isSmart: false,
          isActive: true,
          currentPower: 120,
          monthlyConsumption: 90,
          lastUsed: DateTime.now(),
          schedule: {},
          icon: 'kitchen',
        ),
        Appliance(
          id: 'tv_1',
          name: 'Smart TV',
          type: 'TV',
          room: 'Living Room',
          powerRating: 100,
          isSmart: true,
          isActive: false,
          currentPower: 0,
          monthlyConsumption: 20,
          lastUsed: DateTime.now().subtract(Duration(hours: 2)),
          schedule: {},
          icon: 'tv',
        ),
        Appliance(
          id: 'washer_1',
          name: 'Washing Machine',
          type: 'Washing Machine',
          room: 'Laundry',
          powerRating: 500,
          isSmart: true,
          isActive: false,
          currentPower: 0,
          monthlyConsumption: 25,
          lastUsed: DateTime.now().subtract(Duration(days: 1)),
          schedule: {'on': '10:00', 'duration': '2h'},
          icon: 'local_laundry_service',
        ),
        Appliance(
          id: 'solar_1',
          name: 'Solar Panel',
          type: 'Solar Panel',
          room: 'Roof',
          powerRating: 4000,
          isSmart: false,
          isActive: true,
          currentPower: -3200,
          monthlyConsumption: -400,
          lastUsed: DateTime.now(),
          schedule: {},
          icon: 'solar_power',
        ),
        Appliance(
          id: 'heater_1',
          name: 'Water Heater',
          type: 'Water Heater',
          room: 'Bathroom',
          powerRating: 2000,
          isSmart: true,
          isActive: true,
          currentPower: 1800,
          monthlyConsumption: 150,
          lastUsed: DateTime.now(),
          schedule: {'on': '07:00', 'off': '09:00'},
          icon: 'water',
        ),
        Appliance(
          id: 'charger_1',
          name: 'EV Charger',
          type: 'Charger',
          room: 'Garage',
          powerRating: 7200,
          isSmart: true,
          isActive: false,
          currentPower: 0,
          monthlyConsumption: 300,
          lastUsed: DateTime.now().subtract(Duration(days: 1)),
          schedule: {'on': '02:00', 'duration': '6h'},
          icon: 'battery_charging_full',
        ),
      ];
      _filteredAppliances = _appliances;
      _isLoading = false;
    });
  }

  void _filterAppliances(String filter) {
    setState(() {
      _selectedFilter = filter;
      switch (filter) {
        case 'Active':
          _filteredAppliances = _appliances.where((a) => a.isActive).toList();
          break;
        case 'Inactive':
          _filteredAppliances = _appliances.where((a) => !a.isActive).toList();
          break;
        case 'Smart':
          _filteredAppliances = _appliances.where((a) => a.isSmart).toList();
          break;
        case 'High Usage':
          _filteredAppliances = _appliances.where((a) => a.currentPower > 500).toList();
          break;
        default:
          _filteredAppliances = _appliances;
      }
    });
  }

  Widget _buildFilterChips() {
    return Container(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final filter = _filters[index];
          return GestureDetector(
            onTap: () => _filterAppliances(filter),
            child: Container(
              margin: EdgeInsets.only(right: 12),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: _selectedFilter == filter 
                    ? AppColors.primary 
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                filter,
                style: TextStyle(
                  color: _selectedFilter == filter ? Colors.white : Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatsBar() {
    final activeCount = _appliances.where((a) => a.isActive).length;
    final smartCount = _appliances.where((a) => a.isSmart).length;
    final totalPower = _appliances.fold(0.0, (sum, a) => sum + a.currentPower);

    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Text(
                activeCount.toString(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Active',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Text(
                smartCount.toString(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Smart',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Text(
                '${totalPower.toStringAsFixed(0)}W',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Total Power',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : Column(
              children: [
                SizedBox(height: 16),
                _buildFilterChips(),
                SizedBox(height: 16),
                _buildStatsBar(),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _loadAppliances,
                    backgroundColor: AppColors.background,
                    color: AppColors.primary,
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _filteredAppliances.length,
                      itemBuilder: (context, index) {
                        return ApplianceCard(
                          appliance: _filteredAppliances[index],
                          onTap: () {
                            _showApplianceDetails(_filteredAppliances[index]);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewAppliance,
        backgroundColor: AppColors.primary,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showApplianceDetails(Appliance appliance) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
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
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    appliance.name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Switch(
                    value: appliance.isActive,
                    onChanged: (value) {
                      setState(() {
                        appliance.isActive = value;
                      });
                      Navigator.pop(context);
                    },
                    activeColor: AppColors.primary,
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                '${appliance.room} • ${appliance.type}',
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 24),
              _buildDetailRow(
                'Power Rating',
                '${appliance.powerRating}W',
              ),
              _buildDetailRow(
                'Current Usage',
                '${appliance.currentPower}W',
              ),
              _buildDetailRow(
                'Monthly Consumption',
                '${appliance.monthlyConsumption}kWh',
              ),
              _buildDetailRow(
                'Status',
                appliance.isActive ? 'Active' : 'Inactive',
                color: appliance.isActive ? Colors.green : Colors.red,
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  'Edit Schedule',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: color ?? Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _addNewAppliance() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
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
                SizedBox(height: 24),
                Text(
                  'Add New Appliance',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 24),
                _buildTextField('Appliance Name'),
                SizedBox(height: 16),
                _buildDropdown('Type', ApplianceTypes.types),
                SizedBox(height: 16),
                _buildTextField('Power Rating (W)'),
                SizedBox(height: 16),
                _buildDropdown('Room', _rooms),
                SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          side: BorderSide(color: AppColors.primary),
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          'Add Appliance',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(String label, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButton<String>(
            value: options.first,
            isExpanded: true,
            dropdownColor: AppColors.cardBackground,
            style: TextStyle(color: Colors.white),
            underline: SizedBox(),
            onChanged: (value) {},
            items: options.map((option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(option),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
