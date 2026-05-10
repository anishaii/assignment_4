import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, String>> gridItems = const [
    {"name": "img1", "image": "assets/images/placeholder.jpg"},
    {"name": "img2", "image": "assets/images/placeholder.jpg"},
    {"name": "img3", "image": "assets/images/placeholder.jpg"},
    {"name": "img4", "image": "assets/images/placeholder.jpg"},
    {"name": "img5", "image": "assets/images/placeholder.jpg"},
    {"name": "img6", "image": "assets/images/placeholder.jpg"},
    {"name": "img7", "image": "assets/images/placeholder.jpg"},
    {"name": "img8", "image": "assets/images/placeholder.jpg"},
    {"name": "img9", "image": "assets/images/placeholder.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Grid View Screen"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: gridItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            final item = gridItems[index];

            return Card(
              elevation: 5,
              shadowColor: Colors.black45,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      item["image"]!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      item["name"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
