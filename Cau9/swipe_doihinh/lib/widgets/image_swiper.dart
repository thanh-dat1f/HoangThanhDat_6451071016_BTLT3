import 'package:flutter/material.dart';

class ImageSwiper extends StatefulWidget {
  final String mssv;
  const ImageSwiper({super.key, required this.mssv});

  @override
  State<ImageSwiper> createState() => _ImageSwiperState();
}

class _ImageSwiperState extends State<ImageSwiper> {
  // Controller để quản lý PageView
  final PageController _pageController = PageController();

  // Theo dõi vị trí hình hiện tại
  int _currentIndex = 0;

  // Danh sách 3 URL hình ảnh mẫu (bạn có thể thay bằng link khác hoặc dùng asset)
  final List<String> _images = [
    'https://picsum.photos/id/1018/800/600',
    'https://picsum.photos/id/1015/800/600',
    'https://picsum.photos/id/1019/800/600',
  ];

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
        const SizedBox(height: 10),

        // Vùng chứa hình ảnh có thể vuốt
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: _images.length,
            // Cập nhật trạng thái khi người dùng vuốt sang trang mới
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    _images[index],
                    fit: BoxFit.cover,
                    // Hiển thị vòng xoay loading trong lúc tải ảnh từ mạng
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator());
                    },
                  ),
                ),
              );
            },
          ),
        ),

        // Bộ đếm hiển thị (VD: Hình 1 / 3)
        Padding(
          padding: const EdgeInsets.only(bottom: 30.0),
          child: Text(
            "Hình ${_currentIndex + 1} / ${_images.length}",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    // Luôn nhớ dispose controller để giải phóng bộ nhớ
    _pageController.dispose();
    super.dispose();
  }
}