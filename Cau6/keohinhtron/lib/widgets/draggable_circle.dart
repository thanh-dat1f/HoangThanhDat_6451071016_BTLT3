import 'package:flutter/material.dart';

class DraggableCircle extends StatefulWidget {
  final String mssv;

  const DraggableCircle({super.key, required this.mssv});

  @override
  State<DraggableCircle> createState() => _DraggableCircleState();
}

class _DraggableCircleState extends State<DraggableCircle> {
  // Vị trí ban đầu của hình tròn
  Offset position = const Offset(100, 100);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned(
          top: 50,
          left: 20,
          child: Text(
            "MSSV: ${widget.mssv}",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),

        Positioned(
          left: position.dx,
          top: position.dy,
          child: GestureDetector(
            onPanUpdate: (details) {
              setState(() {

                position += details.delta;
              });
            },
            child: Container(
              width: 100,
              height: 100,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2)
                ],
              ),
              child: const Center(
                child: Text(
                  "Kéo tôi",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}