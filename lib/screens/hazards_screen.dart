import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/hazard_model.dart';
import '../utils/constants.dart';
import 'hazard_detail_screen.dart';

class HazardsScreen extends StatefulWidget {
  const HazardsScreen({super.key});

  @override
  State<HazardsScreen> createState() => _HazardsScreenState();
}

class _HazardsScreenState extends State<HazardsScreen> {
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

  Color severityColor(String s) {
    switch (s) {
      case "High":
        return AppColors.danger;
      case "Medium":
        return AppColors.warning;
      default:
        return AppColors.safe;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "All Hazards",
          style: TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: hazards.isEmpty
          ? const Center(
              child: Text(
                "No hazards recorded",
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: hazards.length,
              itemBuilder: (context, index) {
                final h = hazards[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HazardDetailScreen(hazard: h),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.accent,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          h.title,
                          style: const TextStyle(color: Colors.white),
                        ),
                        Text(
                          h.severity,
                          style: TextStyle(
                            color: severityColor(h.severity),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
