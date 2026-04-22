import 'package:flutter/material.dart';
import '../models/hazard_model.dart';
import '../utils/constants.dart';

class HazardCard extends StatelessWidget {
  final Hazard hazard;
  final VoidCallback onTap;

  const HazardCard({
    super.key,
    required this.hazard,
    required this.onTap,
  });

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
    return GestureDetector(
      onTap: onTap,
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
              hazard.title,
              style: const TextStyle(color: Colors.white),
            ),
            Text(
              hazard.severity,
              style: TextStyle(
                color: severityColor(hazard.severity),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
