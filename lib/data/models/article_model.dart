class ArticleModel {
  final String id;
  final String title;
  final String subtitle;
  final String body;
  final String imageUrl;
  final String category;
  final List<String> tags;
  final int readMinutes;
  final String? sourceUrl;
  final int likes;

  // Getters pour compatibilité
  String get description => subtitle;
  int get readingTime => readMinutes;

  const ArticleModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.imageUrl,
    required this.category,
    required this.tags,
    required this.readMinutes,
    this.sourceUrl,
    this.likes = 0,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      body: json['body'] as String,
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      tags: List<String>.from(json['tags'] as List),
      readMinutes: json['readMinutes'] as int,
      sourceUrl: json['sourceUrl'] as String?,
      likes: json['likes'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'body': body,
      'imageUrl': imageUrl,
      'category': category,
      'tags': tags,
      'readMinutes': readMinutes,
      'sourceUrl': sourceUrl,
      'likes': likes,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ArticleModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'ArticleModel(id: $id, title: $title, category: $category)';
  }
}
