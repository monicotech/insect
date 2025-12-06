class InsectCategory {
  final String id;
  final String name;
  final String icon;
  final String description;
  final int insectCount;

  InsectCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.insectCount,
  });

  factory InsectCategory.fromJson(Map<String, dynamic> json) {
    return InsectCategory(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      description: json['description'] ?? '',
      insectCount: json['insectCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'description': description,
      'insectCount': insectCount,
    };
  }

  // Données mockées pour les catégories
  static List<InsectCategory> getMockCategories() {
    return [
      InsectCategory(
        id: 'butterflies',
        name: 'Papillons',
        icon: '🦋',
        description: 'Lépidoptères aux ailes colorées',
        insectCount: 25,
      ),
      InsectCategory(
        id: 'beetles',
        name: 'Coléoptères',
        icon: '🪲',
        description: 'Insectes à élytres durs',
        insectCount: 18,
      ),
      InsectCategory(
        id: 'spiders',
        name: 'Araignées',
        icon: '🕷️',
        description: 'Arachnides tisseuses',
        insectCount: 12,
      ),
      InsectCategory(
        id: 'bees',
        name: 'Abeilles',
        icon: '🐝',
        description: 'Hyménoptères pollinisateurs',
        insectCount: 8,
      ),
      InsectCategory(
        id: 'ants',
        name: 'Fourmis',
        icon: '🐜',
        description: 'Insectes sociaux organisés',
        insectCount: 15,
      ),
      InsectCategory(
        id: 'flies',
        name: 'Mouches',
        icon: '🪰',
        description: 'Diptères volants',
        insectCount: 10,
      ),
      InsectCategory(
        id: 'bugs',
        name: 'Punaises',
        icon: '🐛',
        description: 'Hémiptères piqueurs',
        insectCount: 7,
      ),
      InsectCategory(
        id: 'dragonflies',
        name: 'Libellules',
        icon: '🪰',
        description: 'Odonates aquatiques',
        insectCount: 6,
      ),
    ];
  }
}
