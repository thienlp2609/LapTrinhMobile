import 'package:flutter/material.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final blue = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text("Call")),
      body: ListView(
        children: [
          // Header giống main
          _HeaderBlock(
            title: "Oeschinen Lake Campground",
            subtitle: "Kandersteg, Switzerland",
            rating: 41,
          ),

          // Nội dung riêng của CALL
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // số điện thoại demo
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Icons.phone, color: blue),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            "+41 33 675 11 18",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                          ),
                        ),
                        TextButton(
                          onPressed: () => _snack(context, "Calling... (demo)"),
                          child: const Text("CALL"),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // keypad demo
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Quick Dial", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 12),
                        _Keypad(
                          onPressed: (v) => _snack(context, "Pressed $v (demo)"),
                          primary: blue,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Header tái sử dụng
class _HeaderBlock extends StatelessWidget {
  final String title;
  final String subtitle;
  final int rating;
  const _HeaderBlock({required this.title, required this.subtitle, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          "assets/images/lake.jpg",
          height: 250,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                    const SizedBox(height: 8),
                    Text(subtitle),
                  ],
                ),
              ),
              const Icon(Icons.star, color: Colors.red),
              const SizedBox(width: 4),
              Text("$rating"),
            ],
          ),
        ),
      ],
    );
  }
}

class _Keypad extends StatelessWidget {
  final void Function(String) onPressed;
  final Color primary;
  const _Keypad({required this.onPressed, required this.primary});

  @override
  Widget build(BuildContext context) {
    final keys = [
      ["1", "2", "3"],
      ["4", "5", "6"],
      ["7", "8", "9"],
      ["*", "0", "#"],
    ];
    return Column(
      children: keys
          .map(
            (row) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: row
              .map(
                (k) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: ElevatedButton(
                onPressed: () => onPressed(k),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary.withOpacity(.08),
                  foregroundColor: primary,
                  minimumSize: const Size(80, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: Text(k, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              ),
            ),
          )
              .toList(),
        ),
      )
          .toList(),
    );
  }
}
