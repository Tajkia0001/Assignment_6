import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List<String>.generate(20, (i) => "List Item ${i + 1}");

    return Scaffold(
      appBar: AppBar(title: const Text("ListView Page")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.star, color: Colors.blue),
            title: Text(items[index]),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("You tapped on ${items[index]}")),
              );
            },
          );
        },
      ),
    );
  }
}