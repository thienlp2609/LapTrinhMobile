import 'package:flutter/material.dart';

class Classroom extends StatelessWidget {
  // Constructor với key
  const Classroom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách Lớp học"),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              item(
                className: 'XML và ứng dụng - Nhóm 1',
                timeId: '2025-2026.1.TIN4583.001',
                numberStudents: '58 học viên',
                backgroundImage:
                    'https://images.unsplash.com/photo-1567095761054-7a02e69e5c43?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              ),
              item(
                className: 'Lập trình ứng dụng cho các thiết bị di động - Nhóm 3',
                timeId: '2025-2026.1.TIN4585.003',
                numberStudents: '70 học viên',
                backgroundImage: 'https://plus.unsplash.com/premium_photo-1673292293042-cafd9c8a3ab3?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8bGElMjBuYXR1cmV8ZW58MHx8MHx8fDA%3D'),
              item(
                className: 'Mạng máy tính - Nhóm 7',
                timeId: '2025-2026.1.TIN4583.007',
                numberStudents: '45 học viên',
                backgroundImage: 'https://images.unsplash.com/photo-1421789665209-c9b2a435e3dc?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fGxhJTIwbmF0dXJlfGVufDB8fDB8fHww'),
              item(
                className: 'Toán rời rạc - Nhóm4',
                timeId: '2025-2026.1.TOA4583.004',
                numberStudents: '60 học viên',
                backgroundImage: 'https://images.unsplash.com/photo-1505142468610-359e7d316be0?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGxhJTIwbmF0dXJlfGVufDB8fDB8fHww'
              ),
              item(
                className: 'Nhập môn lập trình - Nhóm 5',
                timeId: '2025-2026.1.TIN4589.005',
                numberStudents: '50 học viên',
                backgroundImage:'https://images.unsplash.com/photo-1697178440406-cfe425dc5d04?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fHNwbGFzaCUyMGJhY2tncm91bmR8ZW58MHx8MHx8fDA%3D'),
            ],
          ),
        ),
      ),
    );
  }
}

class item extends StatelessWidget {
  // Constructor với key
  final String className; // Tham số String 1
  final String timeId; // Tham số String 2
  final String numberStudents; // Tham số String 3
  final String backgroundImage; // Tham số đường dẫn ảnh

  // Constructor với các tham số bắt buộc và key
  const item({
    Key? key,
    required this.className,
    required this.timeId,
    required this.numberStudents,
    required this.backgroundImage,
  }) : super(key: key);

  void _showCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hủy đăng ký'),
          content: const Text('Hủy đăng ký học phần?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Đóng dialog
              },
              child: const Text('Hủy'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Đóng dialog
              },
              child: const Text('Hủy đăng ký'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(7),
      child: Container(
        width: 400,
        height: 145,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: NetworkImage(
              backgroundImage,
            ), // Sử dụng URL ảnh trực tiếp từ Unsplash
            fit: BoxFit.cover, // Đảm bảo ảnh lấp đầy Container
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      '$className', // Ví dụ: Lập trình ứng dụng cho cá
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis, // Thêm ellipsis khi text dài
                      maxLines: 1,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_horiz, color: Colors.white),
                    onPressed: () {
                      _showCancelDialog(context);
                    },
                  ),
                ],
              ),
              Text(
                '$timeId', // Ví dụ: 2025-2026.1.TIN4403.004
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 18),
              Text(
                '$numberStudents', // Ví dụ: 50 học viên
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
