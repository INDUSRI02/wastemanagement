import 'package:flutter/material.dart';

class ComplaintBoxPage extends StatefulWidget {
  const ComplaintBoxPage({super.key});

  @override
  State<ComplaintBoxPage> createState() => _ComplaintBoxPageState();
}

class _ComplaintBoxPageState extends State<ComplaintBoxPage> {
  final _formKey = GlobalKey<FormState>();
  String? _complaintType;
  String? _place;
  String? _details;

  final List<String> _complaintTypes = [
    'Garbage Issue',
    'Water Leakage',
    'Road Damage',
    'Noise Pollution',
    'Other',
  ];

  void _submitComplaint() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Complaint Submitted"),
          content: Text(
              "Type: $_complaintType\nPlace: $_place\nDetails: $_details\n\nThank you for reporting."),
          actions: [
            TextButton(
              child: const Text("OK"),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );

      // Here you can send complaint data to your backend API
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5), // Light purple shade
      appBar: AppBar(
        title: const Text("Complaint Box"),
        backgroundColor: const Color(0xFF6A1B9A), // Dark purple
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Select Complaint Type",
                  border: OutlineInputBorder(),
                ),
                items: _complaintTypes
                    .map((type) =>
                    DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (value) => setState(() {
                  _complaintType = value;
                }),
                validator: (value) =>
                value == null ? "Please select a complaint type" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Place",
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) => _place = value,
                validator: (value) =>
                value!.isEmpty ? "Please enter the place" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Complaint Details",
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) => _details = value,
                validator: (value) =>
                value!.isEmpty ? "Please enter complaint details" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8E24AA), // Purple
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: _submitComplaint,
                child: const Text(
                  "Submit Complaint",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
