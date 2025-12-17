import 'package:flutter/material.dart';
import 'call_screen.dart';
import 'route_screen.dart';
import 'share_screen.dart';


class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  void _onPressed(BuildContext context, String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pressed $action')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết Địa điểm"),
      ),
      body: ListView(
        children: [
          // Hình
          Image.asset(
            "assets/images/lake.jpg",
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          // Tiêu đề + rating
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Oeschinen Lake Campground",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text("Kandersteg, Switzerland"),
                    ],
                  ),
                ),
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.red),
                    SizedBox(width: 4),
                    Text("41"),
                  ],
                )
              ],
            ),
          ),

          // 3 nút
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildButton(context, Icons.call, "CALL", const CallScreen()),
                _buildButton(context, Icons.near_me, "ROUTE", const RouteScreen()),
                _buildButton(context, Icons.share, "SHARE", const ShareScreen()),
              ],
            )

          ),

          // Nội dung mô tả
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. "
                  "Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. "
                  "A gondola ride from Kandersteg, followed by a half-hour walk through pastures and pine forest, "
                  "leads you to the lake, which warms to 20 degrees Celsius in the summer. "
                  "Activities enjoyed here include rowing, and riding the summer toboggan run.",
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context, IconData icon, String label, Widget screen) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.blue),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => screen),
            );
          },
        ),
        Text(label, style: const TextStyle(color: Colors.blue)),
      ],
    );
  }

}
