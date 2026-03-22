import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class WasteSegregationPage extends StatefulWidget {
  @override
  State<WasteSegregationPage> createState() => _WasteSegregationPageState();
}

class _WasteSegregationPageState extends State<WasteSegregationPage> {
  String result = "";
  final picker = ImagePicker();

  void pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        result = "Example classification result (ML model removed)";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Waste Segregation")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: pickImage, child: Text("Capture Waste Image")),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
          ],
        ),
      ),
    );
  }
}
