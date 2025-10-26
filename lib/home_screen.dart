import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news/models/article.dart';
import 'news_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Articles> articles = [];

  @override
  void initState() {
    super.initState();
    _getNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'NewsApp',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
      body: _newsList(),
    );
  }

  Widget _newsList() {
    return ListView.builder(
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final article = articles[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          elevation: 3,

          child: ListTile(
            contentPadding: const EdgeInsets.all(10.0),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NewsScreen(article: article),
                ),
              );
            },
            leading: Image.network(
              article.urlToImage!,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),

            title: Text(
              article.title ?? "No title",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              article.publishedAt?.split("T").first ?? "Unknown date",
              style: const TextStyle(color: Colors.grey),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Colors.grey,
            ),
          ),
        );
      },
    );
  }

  Future<void> _getNews() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://newsapi.org/v2/everything?sources=al-jazeera-english&q=palestine&apiKey=6fe9cab0d1ac46ac895b6745c16ab6e9',
        ),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List articlesJson = jsonData['articles'];
        final List<Articles> newsArticles = articlesJson
            .map((a) => Articles.fromJson(a))
            .toList();

        setState(() {
          articles = newsArticles
              .where((a) => a.title != null && a.title != "[Removed]")
              .toList();
        });
      } else {
        throw ('Failed to fetch news: ${response.statusCode}');
      }
    } catch (e) {
      throw ('Error: $e');
    }
  }
}
