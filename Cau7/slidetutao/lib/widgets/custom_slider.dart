import 'package:flutter/material.dart';

class CustomSlider extends StatefulWidget{
  final String mssv;
  const CustomSlider({super.key, required this.mssv});

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}
class _CustomSliderState extends State<CustomSlider> {
  double _currentValue = 0.0;
  final double _trackWidth = 300.0;
  final double _thumbSize = 30.0;

  @override
  Widget build(BuildContext context) {
      double leftPosition = (_currentValue / 100) * (_trackWidth - _thumbSize);

      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("MSSV: ${widget.mssv}", style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          Text(
            "Giá trị: ${_currentValue.round()}",
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          const SizedBox(height: 40),
          Center(
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  // Lấy vị trí cục bộ khi kéo trong vùng slider
                  RenderBox box = context.findRenderObject() as RenderBox;
                  Offset localOffset = box.globalToLocal(details.globalPosition);

                  // Tính toán tỷ lệ dựa trên chiều rộng thanh slider
                  double newValue = (localOffset.dx - (MediaQuery.of(context).size.width - _trackWidth) / 2) / (_trackWidth - _thumbSize) * 100;

                  // Giới hạn giá trị trong khoảng [0, 100]
                  _currentValue = newValue.clamp(0, 100);
                });
              },
              child: SizedBox(
                width: _trackWidth,
                height: _thumbSize,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    // Thanh ngang (Track)
                    Container(
                      width: _trackWidth,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    // Phần thanh đã kéo (Active Track)
                    Container(
                      width: leftPosition + (_thumbSize / 2),
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    // Nút tròn kéo (Thumb)
                    Positioned(
                      left: leftPosition,
                      child: Container(
                        width: _thumbSize,
                        height: _thumbSize,
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black26, blurRadius: 4)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
  }
}
