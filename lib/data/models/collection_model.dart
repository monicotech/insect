class CollectionModel {
  final String id;
  final String name;
  final String description;
  final DateTime createdAt;
  final List<String> insectIds; // IDs des insectes dans cette collection

  CollectionModel({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.insectIds,
  });

  factory CollectionModel.create(String name, String description) {
    return CollectionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      description: description,
      createdAt: DateTime.now(),
      insectIds: [],
    );
  }

  factory CollectionModel.fromJson(Map<String, dynamic> json) {
    return CollectionModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      insectIds: List<String>.from(json['insectIds'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'insectIds': insectIds,
    };
  }

  CollectionModel copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? createdAt,
    List<String>? insectIds,
  }) {
    return CollectionModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      insectIds: insectIds ?? this.insectIds,
    );
  }

  int get insectCount => insectIds.length;
}
