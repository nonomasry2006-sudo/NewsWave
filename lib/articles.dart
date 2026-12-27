import 'package:news_app/article.dart';

final List<Article> allArticles = [
  Article(
    title: 'Apple Announces New iPhone 16',
    description: 'The latest iPhone features AI-powered camera and longer battery life.',
    imageAsset: 'lib/assets/apple.jpg', 
    publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  Article(
    title: 'Scientists Discover New Planet',
    description: 'A Earth-like planet found in the habitable zone of a nearby star.',
    imageAsset: 'lib/assets/Science.jpg', 
    publishedAt: DateTime.now().subtract(const Duration(hours: 5)),
  ),
  Article(
    title: 'New Football League Announced',
    description: 'Major changes coming to the football league structure next season.',
    imageAsset: 'lib/assets/Sports.jpg', 
    publishedAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Article(
    title: 'AI Reaches New Milestone',
    description: 'Artificial intelligence achieves human-level performance in coding.',
    imageAsset: 'lib/assets/ai.jpg',  
    publishedAt: DateTime.now().subtract(const Duration(hours: 3)),
  ),
  Article(
    title: 'Global Climate Summit 2026',
    description: 'World leaders gather to discuss urgent climate action plans.',
    imageAsset: 'lib/assets/buisness.jpg',  
    publishedAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
];

List<Article> getArticlesByCategory(String category) {
  return allArticles.where((article) => 
    article.title.toLowerCase().contains(category.toLowerCase()) ||
    article.description.toLowerCase().contains(category.toLowerCase())
  ).toList();
}

final List<String> categories = ['All', 'Tech', 'Sports', 'Science', 'Business', 'Education'];