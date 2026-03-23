import 'package:flutter/material.dart';
import '../widgets/image_swiper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 9: Swipe đổi hình"),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
      ),
      body: const ImageSwiper(mssv: "6451071016"),
    );
  }
}