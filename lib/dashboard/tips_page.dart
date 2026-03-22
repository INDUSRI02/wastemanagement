import 'package:flutter/material.dart';

class TipsPage extends StatelessWidget {
  final List<String> tips = [
    "Segregate waste at source – Dry & Wet bins.",
    "Compost kitchen waste to reduce landfill load.",
    "Avoid single-use plastics.",
    "Recycle paper, plastic, and metal items.",
    "Participate in local cleanliness drives."
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Waste Management Tips")),
      body: ListView.builder(
        itemCount: tips.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text(tips[index]),
            ),
          );
        },
      ),
    );
  }
}
