import 'package:flutter/material.dart';

class AwarenessPage extends StatelessWidget {
  final List<Map<String, String>> awarenessContent = [
    {
      "title": "Why Waste Segregation Matters",
      "content": "Proper segregation helps in recycling and reduces environmental pollution."
    },
    {
      "title": "Impact of Plastic Waste",
      "content": "Plastic takes hundreds of years to decompose and harms marine life."
    },
    {
      "title": "Composting Benefits",
      "content": "Composting converts kitchen waste into natural fertilizer for plants."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("General Awareness")),
      body: ListView.builder(
        itemCount: awarenessContent.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            title: Text(awarenessContent[index]["title"]!),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(awarenessContent[index]["content"]!),
              ),
            ],
          );
        },
      ),
    );
  }
}
