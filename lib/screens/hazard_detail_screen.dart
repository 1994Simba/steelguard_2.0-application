import 'dart:io';
import 'package:flutter/material.dart';
import '../models/hazard_model.dart';
import '../utils/constants.dart';

class HazardDetailScreen extends StatelessWidget {
  final Hazard hazard;

  const HazardDetailScreen({super.key, required this.hazard});

  String formatTimestamp(DateTime t) {
    return "${t.day}/${t.month}/${t.year} "
           "${t.hour}:${t.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Hazard Details",
          style: TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            if (hazard.photoPath.isNotEmpty)
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.accent, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    File(hazard.photoPath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // TITLE
            Text(
              hazard.title,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // SEVERITY
            Text(
              "Severity: ${hazard.severity}",
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            // TIMESTAMP (FIXED)
            Text(
              "Reported: ${formatTimestamp(hazard.timestamp)}",
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            // DESCRIPTION
            const Text(
              "Description",
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              hazard.description.isEmpty
                  ? "No description provided."
                  : hazard.description,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
