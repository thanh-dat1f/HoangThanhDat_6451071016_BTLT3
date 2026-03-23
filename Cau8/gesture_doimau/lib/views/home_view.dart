import 'package:flutter/material.dart';
import '../widgets/interactive_grid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 8: Grid Layout Gesture"),
        backgroundColor: Colors.greenAccent,
        centerTitle: true,
      ),
      body: const InteractiveGrid(mssv: "6451071016"),
    );
  }
}