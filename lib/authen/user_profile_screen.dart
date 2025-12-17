import 'package:flutter/material.dart';
import '../main_screen.dart';
import 'model.dart';

class UserProfileScreen extends StatelessWidget {
  final User userData;
  const UserProfileScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ Sơ Của Tôi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const MainScreen()), (r) => false);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(radius: 60, backgroundImage: NetworkImage(userData.image)),
            const SizedBox(height: 16),
            Text(userData.fullName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('@${userData.username}', style: TextStyle(fontSize: 16, color: Colors.grey[600])),
            const SizedBox(height: 20),

            // Thông tin chi tiết trong Card
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildRow(Icons.email, 'Email', userData.email),
                    const Divider(),
                    _buildRow(Icons.phone, 'SĐT', userData.phone),
                    const Divider(),
                    _buildRow(Icons.cake, 'Ngày sinh', userData.birthDate),
                    const Divider(),
                    _buildRow(Icons.location_on, 'Địa chỉ', userData.fullAddress),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2962FF), size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          )
        ],
      ),
    );
  }
}