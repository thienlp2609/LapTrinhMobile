import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'model.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;
  const ArticleDetailScreen({super.key, required this.article});

  Future<void> _launchURL(BuildContext context) async {
    final Uri url = Uri.parse(article.url);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Không thể mở liên kết')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                article.urlToImage ?? 'https://images.unsplash.com/photo-1764385827473-f897c87aa668?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: Colors.grey),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(article.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Chip(label: Text(article.sourceName), backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1)),
                    const Spacer(),
                    Text(article.publishedAt.split('T')[0], style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 16),
                Text(article.description, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 16, color: Colors.black87)),
                const SizedBox(height: 16),
                Text(article.content, style: const TextStyle(fontSize: 16, height: 1.6)),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () => _launchURL(context),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Đọc toàn bộ bài viết'),
                ),
                const SizedBox(height: 30),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}