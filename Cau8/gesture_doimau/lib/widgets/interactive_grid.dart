import 'package:flutter/material.dart';

class InteractiveGrid extends StatefulWidget {
  final String mssv;
  const InteractiveGrid({super.key, required this.mssv});

  @override
  State<InteractiveGrid> createState() => _InteractiveGridState();
}

class _InteractiveGridState extends State<InteractiveGrid> {
  // Tạo danh sách 9 phần tử để lưu trạng thái (tapped hay chưa) của từng ô
  final List<bool> _isTapped = List.generate(9, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        // Hiển thị MSSV
        Text(
          "MSSV: ${widget.mssv}",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        // Sử dụng Expanded để GridView chiếm phần không gian còn lại
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // Chia làm 3 cột
                crossAxisSpacing: 10, // Khoảng cách ngang giữa các ô
                mainAxisSpacing: 10,  // Khoảng cách dọc giữa các ô
              ),
              itemCount: 9, // Tổng cộng 9 ô vuông
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      // Đảo ngược trạng thái khi người dùng nhấn vào ô
                      _isTapped[index] = !_isTapped[index];
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      // Nếu được tap thì màu xanh, chưa tap thì màu xám
                      color: _isTapped[index] ? Colors.green : Colors.red[300],
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 4)
                      ],
                    ),
                    child: Center(
                      child: Text(
                        "Ô ${index + 1}",
                        style: TextStyle(
                          color: _isTapped[index] ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}