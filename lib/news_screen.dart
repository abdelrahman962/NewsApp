import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'models/article.dart';

class NewsScreen extends StatelessWidget {
  final Articles article;
  const NewsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final String fullText = [
      if (article.description != null && article.description!.isNotEmpty)
        article.description!,
      if (article.content != null && article.content!.isNotEmpty)
        article.content!,
    ].join("\n\n");

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'News Detail',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (article.urlToImage != null)
            Image.network(article.urlToImage!, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Text(
            article.title ?? 'No Title',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            article.author?.isNotEmpty == true
                ? article.author!
                : 'Unknown Author',
            style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 6),
          Text(
            article.publishedAt ?? 'Unknown Date',
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Text(
            fullText.isNotEmpty ? fullText : "No Description Available",
            style: const TextStyle(fontSize: 16, height: 1.4),
          ),
          const SizedBox(height: 8),
          if (article.url != null && article.url!.isNotEmpty)
            Center(
              child: ElevatedButton(
                onPressed: () => _launchURL(article.url!),
                child: const Text('Read More'),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw 'Could not launch $url';
    }
  }
}
