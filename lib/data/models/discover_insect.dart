class DiscoverInsect {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final String summary;
  final String imageUrl;
  final String categoryId;
  final List<String> characteristics;
  final String habitat;
  final String diet;
  final String size;
  final bool isDangerous;
  final String rarity; // common, uncommon, rare

  DiscoverInsect({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.summary,
    required this.imageUrl,
    required this.categoryId,
    required this.characteristics,
    required this.habitat,
    required this.diet,
    required this.size,
    required this.isDangerous,
    required this.rarity,
  });

  factory DiscoverInsect.fromJson(Map<String, dynamic> json) {
    return DiscoverInsect(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      scientificName: json['scientificName'] ?? '',
      description: json['description'] ?? '',
      summary: json['summary'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      categoryId: json['categoryId'] ?? '',
      characteristics: List<String>.from(json['characteristics'] ?? []),
      habitat: json['habitat'] ?? '',
      diet: json['diet'] ?? '',
      size: json['size'] ?? '',
      isDangerous: json['isDangerous'] ?? false,
      rarity: json['rarity'] ?? 'common',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'scientificName': scientificName,
      'description': description,
      'summary': summary,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
      'characteristics': characteristics,
      'habitat': habitat,
      'diet': diet,
      'size': size,
      'isDangerous': isDangerous,
      'rarity': rarity,
    };
  }

  // Données mockées pour les insectes
  static List<DiscoverInsect> getMockInsects() {
    return [
      // Papillons
      DiscoverInsect(
        id: 'monarch_butterfly',
        name: 'Papillon Monarque',
        scientificName: 'Danaus plexippus',
        description:
            'Le papillon Monarque est célèbre pour ses migrations spectaculaires de milliers de kilomètres. Ses ailes orange vif avec des bordures noires le rendent facilement identifiable.',
        summary: 'Papillon migrateur aux ailes orange et noires',
        imageUrl: 'https://example.com/monarch.jpg',
        categoryId: 'butterflies',
        characteristics: [
          'Ailes orange vif',
          'Bordures et nervures noires',
          'Points blancs sur les bordures',
          'Envergure : 8-10 cm',
        ],
        habitat: 'Prairies, jardins, zones de migration',
        diet: 'Nectar de fleurs (adulte), asclépiades (chenille)',
        size: '8-10 cm d\'envergure',
        isDangerous: false,
        rarity: 'common',
      ),
      DiscoverInsect(
        id: 'swallowtail',
        name: 'Machaon',
        scientificName: 'Papilio machaon',
        description:
            'Le Machaon est l\'un des plus grands papillons d\'Europe. Il est reconnaissable à ses ailes jaunes ornées de motifs noirs et à ses "queues" caractéristiques.',
        summary: 'Grand papillon jaune aux queues distinctives',
        imageUrl: 'https://example.com/swallowtail.jpg',
        categoryId: 'butterflies',
        characteristics: [
          'Ailes jaunes avec motifs noirs',
          'Queues sur les ailes postérieures',
          'Taches bleues et rouges',
          'Envergure : 7-9 cm',
        ],
        habitat: 'Jardins, prairies, collines',
        diet: 'Nectar de fleurs diverses',
        size: '7-9 cm d\'envergure',
        isDangerous: false,
        rarity: 'uncommon',
      ),

      // Coléoptères
      DiscoverInsect(
        id: 'ladybug',
        name: 'Coccinelle à sept points',
        scientificName: 'Coccinella septempunctata',
        description:
            'La coccinelle à sept points est un petit coléoptère bénéfique pour les jardins. Elle se nourrit de pucerons et autres parasites des plantes.',
        summary: 'Petit coléoptère rouge à points noirs',
        imageUrl: 'https://example.com/ladybug.jpg',
        categoryId: 'beetles',
        characteristics: [
          'Corps arrondi et bombé',
          'Élytres rouges avec 7 points noirs',
          'Taille : 5-8 mm',
          'Antennes courtes',
        ],
        habitat: 'Jardins, prairies, cultures',
        diet: 'Pucerons et autres petits insectes',
        size: '5-8 mm',
        isDangerous: false,
        rarity: 'common',
      ),
      DiscoverInsect(
        id: 'stag_beetle',
        name: 'Lucane cerf-volant',
        scientificName: 'Lucanus cervus',
        description:
            'Le plus grand coléoptère d\'Europe, le mâle possède des mandibules impressionnantes ressemblant aux bois d\'un cerf.',
        summary: 'Grand coléoptère aux mandibules développées',
        imageUrl: 'https://example.com/stag_beetle.jpg',
        categoryId: 'beetles',
        characteristics: [
          'Mandibules développées (mâle)',
          'Corps brun-noir brillant',
          'Taille : 3-8 cm',
          'Pattes robustes',
        ],
        habitat: 'Forêts de chênes, parcs',
        diet: 'Sève d\'arbres, fruits mûrs',
        size: '3-8 cm',
        isDangerous: false,
        rarity: 'rare',
      ),

      // Abeilles
      DiscoverInsect(
        id: 'honey_bee',
        name: 'Abeille domestique',
        scientificName: 'Apis mellifera',
        description:
            'L\'abeille domestique est un insecte social crucial pour la pollinisation. Elle vit en colonies organisées et produit du miel.',
        summary: 'Insecte pollinisateur social producteur de miel',
        imageUrl: 'https://example.com/honey_bee.jpg',
        categoryId: 'bees',
        characteristics: [
          'Corps velu brun-doré',
          'Ailes transparentes',
          'Taille : 12-15 mm',
          'Dard avec barbillons',
        ],
        habitat: 'Ruches, jardins, prairies fleuries',
        diet: 'Nectar et pollen',
        size: '12-15 mm',
        isDangerous: false,
        rarity: 'common',
      ),

      // Araignées
      DiscoverInsect(
        id: 'garden_spider',
        name: 'Épeire diadème',
        scientificName: 'Araneus diadematus',
        description:
            'L\'épeire diadème est une araignée orbitèle qui tisse des toiles circulaires parfaites. Elle est reconnaissable à sa croix blanche sur l\'abdomen.',
        summary: 'Araignée tisseuse de toiles circulaires',
        imageUrl: 'https://example.com/garden_spider.jpg',
        categoryId: 'spiders',
        characteristics: [
          'Abdomen avec motif en croix',
          'Pattes rayées',
          'Taille : 10-17 mm',
          'Toile circulaire',
        ],
        habitat: 'Jardins, haies, forêts',
        diet: 'Insectes volants capturés',
        size: '10-17 mm',
        isDangerous: false,
        rarity: 'common',
      ),

      // Fourmis
      DiscoverInsect(
        id: 'black_ant',
        name: 'Fourmi noire des jardins',
        scientificName: 'Lasius niger',
        description:
            'La fourmi noire des jardins est l\'une des espèces les plus communes. Elle vit en colonies et cultive des pucerons pour leur miellat.',
        summary: 'Fourmi sociale commune des jardins',
        imageUrl: 'https://example.com/black_ant.jpg',
        categoryId: 'ants',
        characteristics: [
          'Corps noir brillant',
          'Antennes coudées',
          'Taille : 3-5 mm',
          'Vie en colonies',
        ],
        habitat: 'Jardins, pelouses, sous les pierres',
        diet: 'Miellat, graines, insectes morts',
        size: '3-5 mm',
        isDangerous: false,
        rarity: 'common',
      ),

      // Libellules
      DiscoverInsect(
        id: 'dragonfly',
        name: 'Libellule déprimée',
        scientificName: 'Libellula depressa',
        description:
            'La libellule déprimée est un prédateur efficace qui chasse en vol. Elle est reconnaissable à son abdomen aplati et ses ailes transparentes.',
        summary: 'Prédateur volant aux ailes transparentes',
        imageUrl: 'https://example.com/dragonfly.jpg',
        categoryId: 'dragonflies',
        characteristics: [
          'Abdomen aplati',
          'Quatre ailes transparentes',
          'Grands yeux composés',
          'Taille : 4-5 cm',
        ],
        habitat: 'Étangs, mares, rivières',
        diet: 'Moustiques, mouches, autres insectes',
        size: '4-5 cm',
        isDangerous: false,
        rarity: 'uncommon',
      ),
    ];
  }

  // Filtrer par catégorie
  static List<DiscoverInsect> getInsectsByCategory(String categoryId) {
    return getMockInsects()
        .where((insect) => insect.categoryId == categoryId)
        .toList();
  }

  // Rechercher des insectes
  static List<DiscoverInsect> searchInsects(String query) {
    if (query.trim().isEmpty) return getMockInsects();

    final lowerQuery = query.toLowerCase();
    return getMockInsects().where((insect) {
      return insect.name.toLowerCase().contains(lowerQuery) ||
          insect.scientificName.toLowerCase().contains(lowerQuery) ||
          insect.summary.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
