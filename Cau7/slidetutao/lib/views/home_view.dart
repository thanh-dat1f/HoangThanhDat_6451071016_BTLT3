import 'package:flutter/material.dart';
import '../widgets/custom_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 7: Custom Slider"),
        centerTitle: true,
      ),
      body: const CustomSlider(mssv: "6451071016"),
    );
  }
}