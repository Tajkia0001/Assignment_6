import 'package:flutter/material.dart';

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("GridView Page")),
      body: GridView.count(
        crossAxisCount: 2, // প্রতি সারিতে 2টা আইটেম
        children: List.generate(8, (index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: Center(
              child: Text(
                "Item ${index + 1}",
                style: const TextStyle(fontSize: 18),
              ),
            ),
          );
        }),
      ),
    );
  }
}