import 'package:flutter/material.dart';
import 'package:news_app/articles.dart';
import 'package:news_app/news_card.dart';
import 'news_details_screen.dart';

class NewsListScreen extends StatelessWidget {
  final String category;

  const NewsListScreen({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final articles = category == 'All' 
        ? allArticles 
        : getArticlesByCategory(category);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 150, 203, 248),
            Color.fromARGB(255, 212, 82, 199),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(
            '$category News',
            style: const TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
        body: articles.isEmpty
            ? const Center(
                child: Text(
                  'No articles found',
                  style: TextStyle(color: Colors.white70),
                ),
              )
            : ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  final article = articles[index];
                  return NewsCard(
                    article: article,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NewsDetailsScreen(
                            article: article,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}