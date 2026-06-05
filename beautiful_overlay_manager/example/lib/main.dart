import 'package:example/package/full_screen_loader.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Stack(
          children: [
            Center(child: Text('Hello World!')),
            FullScreenLoader(),
          ],
        ),
      ),
    );
  }
}
