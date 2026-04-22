import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../utils/constants.dart';
import '../models/hazard_model.dart';
import 'hazards_screen.dart';
import 'add_hazard_screen.dart';

class HazardsDashboard extends StatefulWidget {
  const HazardsDashboard({super.key});

  @override
  State<HazardsDashboard> createState() => _HazardsDashboardState();
}

class _HazardsDashboardState extends State<HazardsDashboard> {
  List<Hazard> hazards = [];

  @override
  void initState() {
    super.initState();
    _loadHazards();
  }

  void _loadHazards() {
    setState(() {
      hazards = Hive.box<Hazard>('hazards').values.toList();
    });
  }

  int count(String severity) {
    return hazards.where((h) => h.severity == severity).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Hazard Dashboard",
          style: TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(   // ⭐ FIX: prevents overflow
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _metricTile("Total Hazards", hazards.length, Colors.white),
            const SizedBox(height: 14),
            _metricTile("High Risk", count("High"), AppColors.danger),
            const SizedBox(height: 14),
            _metricTile("Medium Risk", count("Medium"), AppColors.warning),
            const SizedBox(height: 14),
            _metricTile("Low Risk", count("Low"), AppColors.safe),

            const SizedBox(height: 30),

            _actionButton(
              context,
              label: "Add Hazard",
              icon: Icons.add,
              screen: const AddHazardScreen(),
            ),

            const SizedBox(height: 14),

            _actionButton(
              context,
              label: "View All Hazards",
              icon: Icons.list,
              screen: const HazardsScreen(),
            ),

            const SizedBox(height: 40), // breathing room
          ],
        ),
      ),
    );
  }

  Widget _metricTile(String label, int value, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.accent, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 18)),
          Text(
            value.toString(),
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(BuildContext context,
      {required String label, required IconData icon, required Widget screen}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: AppColors.accent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          side: const BorderSide(color: AppColors.accent, width: 1.5),
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => screen),
          );
          _loadHazards();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.accent),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
