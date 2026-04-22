import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'hazards_dashboard.dart';
import 'checklist_screen.dart';
import 'handover_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final formattedDate = "${today.day}/${today.month}/${today.year}";

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Dashboard",
          style: TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(   // ⭐ FIX: makes screen scrollable
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome, Integrity",
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Today: $formattedDate",
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Quick Actions",
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _quickButton(
              context,
              icon: Icons.warning,
              label: "Hazards",
              screen: const HazardsDashboard(),
            ),

            const SizedBox(height: 14),

            _quickButton(
              context,
              icon: Icons.checklist,
              label: "Checklist",
              screen: const ChecklistScreen(),
            ),

            const SizedBox(height: 14),

            _quickButton(
              context,
              icon: Icons.swap_horiz,
              label: "Handover",
              screen: const HandoverScreen(),
            ),

            const SizedBox(height: 40), // extra breathing room
          ],
        ),
      ),
    );
  }

  Widget _quickButton(BuildContext context,
      {required IconData icon,
      required String label,
      required Widget screen}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: AppColors.accent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          side: const BorderSide(color: AppColors.accent, width: 1.5),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => screen),
          );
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
