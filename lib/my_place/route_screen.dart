import 'package:flutter/material.dart';

class RouteScreen extends StatelessWidget {
  const RouteScreen({super.key});

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final blue = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text("Route")),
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
                // Bản đồ placeholder
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    "assets/images/europe_map.jpg",
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),

                // Thông tin tuyến đường
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: const [
                        _RouteRow(icon: Icons.directions_walk, label: "Walk", value: "30 min from gondola"),
                        SizedBox(height: 10),
                        _RouteRow(icon: Icons.terrain, label: "Elevation", value: "+150 m"),
                        SizedBox(height: 10),
                        _RouteRow(icon: Icons.thermostat, label: "Best season", value: "Summer (20°C)"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Nút hành động
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.near_me),
                    label: const Text("Start Navigation (demo)"),
                    onPressed: () => _snack(context, "Opening Maps... (demo)"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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

class _RouteRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _RouteRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final blue = Theme.of(context).colorScheme.primary;
    return Row(
      children: [
        Icon(icon, color: blue),
        const SizedBox(width: 12),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const Spacer(),
        Text(value),
      ],
    );
  }
}
