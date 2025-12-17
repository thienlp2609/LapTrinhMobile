import 'package:flutter/material.dart';

// --- Import các file màn hình theo yêu cầu ---
import 'news/new_list_screen.dart';
import 'authen/login_screen.dart';
import 'products/my_product.dart';
import 'my_place/my_place.dart';
import 'clasroom/classroom.dart';
import 'other/sent_feedback.dart';
import 'other/tinh_bmi.dart';
import 'other/couter.dart';
import 'other/change_color.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar với màu chủ đạo, icon 3 gạch sẽ tự động hiện
      appBar: AppBar(
        title: const Text("Trang Chủ"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),

      // Menu trượt (Drawer)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header của Menu (Màu tím/xanh như ảnh mẫu)
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF6200EA)), // Màu tím đậm
              accountName: Text(
                "Lê Phước Thiên",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: Text("22T1020749"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text("LT", style: TextStyle(fontSize: 24, color: Color(0xFF6200EA))),
              ),
            ),


            _buildMenuItem(context, '1. Bộ đếm (Counter)', const CounterScreen()),
            _buildMenuItem(context, '2. Đổi màu nền', const ChangeColorScreen()),
            _buildMenuItem(context, '3. Danh sách lớp học', const Classroom()),
            _buildMenuItem(context, '4. Place article', const MyPlace()),
            _buildMenuItem(context, '5. Tính BMI', const TinhBMIPage()),
            _buildMenuItem(context, '6. Form Đăng nhập', const LoginScreen()),
            _buildMenuItem(context, '7. Tin tức (News)', const NewsListScreen()),
            _buildMenuItem(context, '8. Quản lý Sản phẩm', const ProductDisplayScreen()),
            _buildMenuItem(context, '9. Gửi phản hồi', const SendFeedbackPage()),
          ],
        ),
      ),

      // Nội dung chính giữa màn hình
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "Tổng hợp bài tập Flutter",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            SizedBox(height: 16),
            Text(
              "Lê Phước Thiên",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "22T1020749",
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // Hàm tạo từng dòng trong menu để code gọn gàng
  Widget _buildMenuItem(BuildContext context, String title, Widget screen) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // Đóng Drawer trước khi chuyển màn hình
        Navigator.pop(context);
        // Chuyển sang màn hình mới (tự động có nút Back)
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
    );
  }
}