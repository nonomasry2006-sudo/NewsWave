class Article {
  final String title;
  final String description;
  final String imageAsset;  
  final DateTime publishedAt;

  const Article({
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.publishedAt,
  });

  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      title: map['title'] as String? ?? 'Untitled',
      description: map['description'] as String? ?? '',
      imageAsset: map['imageAsset'] as String? ?? 'lib/assets/default.jpg',
      publishedAt: DateTime.parse(
        map['publishedAt'] as String? ?? DateTime.now().toIso8601String()
      ),
    );
  }

  String get timeAgo {
    final difference = DateTime.now().difference(publishedAt);
    if (difference.inHours > 0) return '${difference.inHours}h ago';
    if (difference.inMinutes > 0) return '${difference.inMinutes}m ago';
    return 'Just now';
  }
}