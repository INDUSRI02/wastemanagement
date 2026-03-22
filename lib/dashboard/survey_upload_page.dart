import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SurveyUploadPage extends StatefulWidget {
  const SurveyUploadPage({super.key});

  @override
  State<SurveyUploadPage> createState() => _SurveyUploadPageState();
}

class _SurveyUploadPageState extends State<SurveyUploadPage> {
  final List<File> _selectedImages = [];
  final picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
    }
  }

  Future<void> _captureImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
    }
  }

  void _submitSurvey() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Survey uploaded (dummy)")),
    );
    // Later: send to Firebase
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Survey Forms")),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.photo),
                label: const Text("Pick from Gallery"),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: _captureImage,
                icon: const Icon(Icons.camera_alt),
                label: const Text("Capture Photo"),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _selectedImages.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemBuilder: (context, index) =>
                  Image.file(_selectedImages[index], fit: BoxFit.cover),
            ),
          ),
          ElevatedButton(
            onPressed: _submitSurvey,
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }
}
