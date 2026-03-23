import 'package:flutter/material.dart';
import '../widgets/draggable_circle.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 6: Drag Gesture"),
        backgroundColor: Colors.blueAccent,
      ),
      body: const DraggableCircle(mssv: "6451071016"),
    );
  }
}