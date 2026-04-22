import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final List<String> items = [
    "PPE Worn Correctly",
    "Area Free of Spills",
    "Tools in Good Condition",
    "Emergency Exits Clear",
    "Warning Signs Visible",
  ];

  late List<bool> checked;
  late List<TextEditingController> notes;

  @override
  void initState() {
    super.initState();
    checked = List<bool>.filled(items.length, false);
    notes = List.generate(items.length, (_) => TextEditingController());
  }

  @override
  void dispose() {
    for (var c in notes) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Checklist",
          style: TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(), // tap outside to close keyboard
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                for (int i = 0; i < items.length; i++) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.accent, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Checkbox(
                          value: checked[i],
                          activeColor: AppColors.accent,
                          onChanged: (v) {
                            setState(() => checked[i] = v!);
                          },
                        ),
                        Expanded(
                          child: Text(
                            items[i],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: notes[i],
                    maxLines: 2,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Notes...",
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: AppColors.accent,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: AppColors.accent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: AppColors.accent, width: 1.5),
                    ),
                    onPressed: () {
                      FocusScope.of(context).unfocus(); // ⭐ closes keyboard instantly

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Checklist submitted"),
                        ),
                      );
                    },
                    child: const Text(
                      "Submit Checklist",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
