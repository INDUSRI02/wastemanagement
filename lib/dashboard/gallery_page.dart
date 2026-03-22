import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  final List<Map<String, String>> _dummyPhotos = const [
    {"image": "assets/village1.jpg", "caption": "Clean-up drive in Village A"},
    {"image": "assets/village2.jpg", "caption": "Awareness camp in Village B"},
    {"image": "assets/village3.jpg", "caption": "Survey session in Village C"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Village Gallery")),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: _dummyPhotos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemBuilder: (context, index) {
          return GridTile(
            footer: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(5),
              child: Text(
                _dummyPhotos[index]['caption']!,
                style: const TextStyle(color: Colors.white, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
            child: Image.asset(_dummyPhotos[index]['image']!, fit: BoxFit.cover),
          );
        },
      ),
    );
  }
}
