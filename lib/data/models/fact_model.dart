class FactModel {
  final String id;
  final String title;
  final String emoji;
  final String summary;
  final String details;
  final String source;
  final String category;
  final bool bookmarked;

  // Getter pour compatibilité
  String get content => details;

  const FactModel({
    required this.id,
    required this.title,
    required this.emoji,
    required this.summary,
    required this.details,
    required this.source,
    required this.category,
    this.bookmarked = false,
  });

  factory FactModel.fromJson(Map<String, dynamic> json) {
    return FactModel(
      id: json['id'] as String,
      title: json['title'] as String,
      emoji: json['emoji'] as String,
      summary: json['summary'] as String,
      details: json['details'] as String,
      source: json['source'] as String,
      category: json['category'] as String,
      bookmarked: json['bookmarked'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'emoji': emoji,
      'summary': summary,
      'details': details,
      'source': source,
      'category': category,
      'bookmarked': bookmarked,
    };
  }

  FactModel copyWith({
    String? id,
    String? title,
    String? emoji,
    String? summary,
    String? details,
    String? source,
    String? category,
    bool? bookmarked,
  }) {
    return FactModel(
      id: id ?? this.id,
      title: title ?? this.title,
      emoji: emoji ?? this.emoji,
      summary: summary ?? this.summary,
      details: details ?? this.details,
      source: source ?? this.source,
      category: category ?? this.category,
      bookmarked: bookmarked ?? this.bookmarked,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FactModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'FactModel(id: $id, title: $title, category: $category, bookmarked: $bookmarked)';
  }
}
