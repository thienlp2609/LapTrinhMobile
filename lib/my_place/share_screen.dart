import 'package:flutter/material.dart';

class ShareScreen extends StatelessWidget {
  const ShareScreen({super.key});

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final blue = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text("Share")),
      body: ListView(
        children: [
          _HeaderBlock(
            title: "Oeschinen Lake Campground",
            subtitle: "Kandersteg, Switzerland",
            rating: 41,
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Preview nội dung sẽ share
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      "Check out Oeschinen Lake! One of the larger Alpine lakes at 1,578m. "
                          "Rowing in summer, toboggan run nearby. 📍Kandersteg, Switzerland",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Danh sách kênh share mẫu
                _ShareTile(
                  icon: Icons.chat_bubble,
                  color: blue,
                  label: "Share to Messages",
                  onTap: (ctx) => _snack(ctx, "Share to Messages (demo)"),
                ),
                const SizedBox(height: 10),
                _ShareTile(
                  icon: Icons.mail,
                  color: blue,
                  label: "Share via Email",
                  onTap: (ctx) => _snack(ctx, "Share via Email (demo)"),
                ),
                const SizedBox(height: 10),
                _ShareTile(
                  icon: Icons.link,
                  color: blue,
                  label: "Copy Link",
                  onTap: (ctx) => _snack(ctx, "Link copied (demo)"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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

class _ShareTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final void Function(BuildContext) onTap;

  const _ShareTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(context),
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: color.withOpacity(.08),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
