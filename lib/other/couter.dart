import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  // Hàm lấy màu cho số dựa trên giá trị
  Color _getNumberColor() {
    if (_counter > 0) return Colors.green;
    if (_counter < 0) return Colors.red;
    return Colors.black87;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Nền trắng như trong ảnh
      appBar: AppBar(
        title: const Text("Bộ Đếm Số"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Giá trị hiện tại:',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 10),

            // Số hiển thị to
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 100, // Cỡ chữ lớn
                fontWeight: FontWeight.bold,
                color: _getNumberColor(),
              ),
            ),

            const SizedBox(height: 40),

            // Hàng nút bấm
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Giảm (Màu Đỏ)
                _buildCustomButton(
                  label: "Giảm",
                  color: Colors.redAccent,
                  onPressed: _decrement,
                ),
                const SizedBox(width: 16),

                // Nút Reset (Màu Xám)
                _buildCustomButton(
                  label: "Reset",
                  color: Colors.grey,
                  onPressed: _reset,
                ),
                const SizedBox(width: 16),

                // Nút Tăng (Màu Xanh lá)
                _buildCustomButton(
                  label: "Tăng",
                  color: Colors.green,
                  onPressed: _increment,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget nút bấm tùy chỉnh để tái sử dụng code
  Widget _buildCustomButton({
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white, // Màu chữ trắng
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Bo tròn giống nút trong ảnh
        ),
        elevation: 3, // Đổ bóng nhẹ
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}