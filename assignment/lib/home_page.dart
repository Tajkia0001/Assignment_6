import 'package:flutter/material.dart';
import 'grid_view.dart';
import 'list_view.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Navigation Example",
      style: TextStyle(color: Colors.blue,
      fontSize:20, 
      fontWeight: FontWeight.bold),)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text("Go to GridView Page"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const GridPage()),
                );
              },
            ),
            ElevatedButton(
              child: const Text("Go to ListView Page"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ListPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
