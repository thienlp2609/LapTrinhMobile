import 'package:flutter/material.dart';
import 'dart:math';

class ChangeColorScreen extends StatefulWidget {
  const ChangeColorScreen({super.key});

  @override
  State<ChangeColorScreen> createState() => _ChangeColorScreenState();
}

class _ChangeColorScreenState extends State<ChangeColorScreen> {
  // Danh sách các màu và tên hiển thị tương ứng
  final List<Map<String, dynamic>> _colors = [
    {'name': 'Trắng', 'color': Colors.white},
    {'name': 'Đỏ', 'color': Colors.red},
    {'name': 'Xanh Lá', 'color': Colors.green},
    {'name': 'Xanh Dương', 'color': Colors.blue},
    {'name': 'Vàng', 'color': Colors.amber},
    {'name': 'Cam', 'color': Colors.orange},
    {'name': 'Tím', 'color': Colors.purple},
    {'name': 'Hồng', 'color': Colors.pink},
    {'name': 'Xám', 'color': Colors.blueGrey},
    {'name': 'Đen', 'color': Colors.black},
  ];

  // Trạng thái mặc định
  int _currentIndex = 0; // Mặc định là Đỏ (index 0)

  void _randomColor() {
    setState(() {
      // Random index mới khác index cũ để màu luôn thay đổi
      int newIndex;
      do {
        newIndex = Random().nextInt(_colors.length);
      } while (newIndex == _currentIndex);

      _currentIndex = newIndex;
    });
  }

  void _resetColor() {
    setState(() {
      _currentIndex = 0; // Về lại màu Đỏ
    });
  }

  @override
  Widget build(BuildContext context) {
    // Lấy thông tin màu hiện tại
    final currentColorInfo = _colors[_currentIndex];
    final Color backgroundColor = currentColorInfo['color'];
    final String colorName = currentColorInfo['name'];

    // Xác định màu chữ dựa trên độ sáng của nền (để luôn dễ đọc)
    final Color textColor = backgroundColor.computeLuminance() > 0.5
        ? Colors.black
        : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor, // Đổi màu nền Scaffold
      appBar: AppBar(
        title: Text("Đổi Màu Nền", style: TextStyle(color: textColor)),
        backgroundColor: Colors.transparent, // AppBar trong suốt
        elevation: 0,
        iconTheme: IconThemeData(color: textColor), // Icon back đổi màu theo nền
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Màu sắc hiện tại:',
              style: TextStyle(
                fontSize: 20,
                color: textColor.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              colorName,
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 60),

            // Hàng nút bấm
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Ngẫu nhiên (Nền trắng, chữ đen như ảnh)
                _buildActionButton(
                  label: "Ngẫu nhiên",
                  onPressed: _randomColor,
                ),
                const SizedBox(width: 20),

                // Nút Đặt lại (Nền trắng, chữ đen như ảnh)
                _buildActionButton(
                  label: "Đặt lại",
                  onPressed: _resetColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white, // Nền nút luôn trắng
        foregroundColor: Colors.black87, // Chữ luôn đen
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30), // Bo tròn nhiều (pill shape)
        ),
        elevation: 5, // Đổ bóng để nổi bật trên nền màu
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}