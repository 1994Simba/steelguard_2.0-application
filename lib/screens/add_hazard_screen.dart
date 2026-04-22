import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../utils/constants.dart';
import '../models/hazard_model.dart';
import '../services/hazard_storage.dart';

class AddHazardScreen extends StatefulWidget {
  const AddHazardScreen({super.key});

  @override
  State<AddHazardScreen> createState() => _AddHazardScreenState();
}

class _AddHazardScreenState extends State<AddHazardScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final picker = ImagePicker();
  final storage = HazardStorage();
  final uuid = const Uuid();

  File? imageFile;
  String severity = "Low";

  late stt.SpeechToText speech;
  bool isListening = false;

  @override
  void initState() {
    super.initState();
    speech = stt.SpeechToText();
  }

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked == null) return;

    final dir = await getApplicationDocumentsDirectory();
    final newPath = "${dir.path}/${uuid.v4()}.jpg";
    final saved = await File(picked.path).copy(newPath);

    setState(() => imageFile = saved);
  }

  Future<void> startListening() async {
    bool available = await speech.initialize();
    if (!available) return;

    setState(() => isListening = true);

    speech.listen(
      onResult: (result) {
        setState(() {
          descController.text = result.recognizedWords;
        });
      },
    );
  }

  void stopListening() {
    speech.stop();
    setState(() => isListening = false);
  }

  Future<void> saveHazard() async {
    if (titleController.text.isEmpty || imageFile == null) return;

    final hazard = Hazard(
      id: uuid.v4(),
      title: titleController.text,
      description: descController.text,
      severity: severity,
      photoPath: imageFile!.path,
      timestamp: DateTime.now(),
    );

    await storage.addHazard(hazard);

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Add Hazard",
          style: TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Title",
                labelStyle: TextStyle(color: Colors.white70),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.accent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.accent, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: descController,
              maxLines: 4,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Description",
                labelStyle: TextStyle(color: Colors.white70),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.accent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.accent, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isListening ? AppColors.danger : AppColors.accent,
                foregroundColor: Colors.black,
              ),
              onPressed: isListening ? stopListening : startListening,
              child: Text(isListening ? "Stop Listening" : "Speak Description"),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              initialValue: severity,
              dropdownColor: Colors.black,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Severity",
                labelStyle: TextStyle(color: Colors.white70),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.accent),
                ),
              ),
              items: const [
                DropdownMenuItem(value: "Low", child: Text("Low")),
                DropdownMenuItem(value: "Medium", child: Text("Medium")),
                DropdownMenuItem(value: "High", child: Text("High")),
              ],
              onChanged: (v) => setState(() => severity = v!),
            ),

            const SizedBox(height: 20),

            imageFile == null
                ? const Text("No image selected", style: TextStyle(color: Colors.white70))
                : Image.file(imageFile!, height: 200),

            const SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.black,
              ),
              onPressed: pickImage,
              child: const Text("Take Photo"),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: saveHazard,
                child: const Text(
                  "Save Hazard",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
