import 'identification_result.dart';

class InsectModel {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final String imagePath;
  final DateTime identifiedAt;
  final double confidence;
  final List<String> characteristics;
  final String habitat;
  final String diet;
  final String size;
  final bool isDangerous;

  // Nouvelles propriétés étendues (optionnelles pour compatibilité)
  final String? family;
  final String? genus;
  final SizeInfo? sizeInfo;
  final Distribution? distribution;
  final Habitat? habitatDetails;
  final ActiveSeasons? activeSeasons;
  final Behavior? behavior;
  final Diet? dietDetails;
  final ImpactOnOrganisms? impactOnOrganisms;
  final String? dangerLevel;
  final DangerDetails? dangerDetails;
  final ControlPrevention? controlPrevention;
  final SafetyAdvice? safetyAdvice;
  final List<String>? interestingFacts;
  final String? conservationStatus;
  final String? ecologicalImportance;

  InsectModel({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.imagePath,
    required this.identifiedAt,
    required this.confidence,
    required this.characteristics,
    required this.habitat,
    required this.diet,
    required this.size,
    required this.isDangerous,
    // Nouvelles propriétés optionnelles
    this.family,
    this.genus,
    this.sizeInfo,
    this.distribution,
    this.habitatDetails,
    this.activeSeasons,
    this.behavior,
    this.dietDetails,
    this.impactOnOrganisms,
    this.dangerLevel,
    this.dangerDetails,
    this.controlPrevention,
    this.safetyAdvice,
    this.interestingFacts,
    this.conservationStatus,
    this.ecologicalImportance,
  });

  /// Crée un InsectModel à partir d'un IdentificationResult
  factory InsectModel.fromIdentificationResult(IdentificationResult result) {
    return InsectModel(
      id: result.id,
      name: result.name,
      scientificName: result.scientificName,
      description: result.description,
      imagePath: result.imagePath,
      identifiedAt: result.identifiedAt,
      confidence: result.confidence,
      characteristics: result.characteristics,
      habitat: result.habitat,
      diet: result.diet,
      size: result.size,
      isDangerous: result.isDangerous,
      // Propriétés étendues
      family: result.family,
      genus: result.genus,
      sizeInfo: result.sizeInfo,
      distribution: result.distribution,
      habitatDetails: result.habitatDetails,
      activeSeasons: result.activeSeasons,
      behavior: result.behavior,
      dietDetails: result.dietDetails,
      impactOnOrganisms: result.impactOnOrganisms,
      dangerLevel: result.dangerLevel,
      dangerDetails: result.dangerDetails,
      controlPrevention: result.controlPrevention,
      safetyAdvice: result.safetyAdvice,
      interestingFacts: result.interestingFacts,
      conservationStatus: result.conservationStatus,
      ecologicalImportance: result.ecologicalImportance,
    );
  }

  factory InsectModel.fromJson(Map<String, dynamic> json) {
    return InsectModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      scientificName: json['scientificName'] ?? '',
      description: json['description'] ?? '',
      imagePath: json['imagePath'] ?? '',
      identifiedAt: DateTime.parse(
        json['identifiedAt'] ?? DateTime.now().toIso8601String(),
      ),
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      characteristics: List<String>.from(json['characteristics'] ?? []),
      habitat: json['habitat'] ?? 'Information non disponible',
      diet: json['diet'] ?? 'Information non disponible',
      size: json['size'] ?? 'Information non disponible',
      isDangerous: json['isDangerous'] ?? false,
      // Nouvelles propriétés optionnelles avec sérialisation améliorée
      family: json['family'],
      genus: json['genus'],
      dangerLevel: json['dangerLevel'],
      interestingFacts: json['interestingFacts'] != null
          ? List<String>.from(json['interestingFacts'])
          : null,
      conservationStatus: json['conservationStatus'],
      ecologicalImportance: json['ecologicalImportance'],
      // Propriétés complexes - désérialisées depuis JSON
      sizeInfo: json['sizeInfo'] != null
          ? SizeInfo.fromJson(json['sizeInfo'])
          : null,
      distribution: json['distribution'] != null
          ? Distribution.fromJson(json['distribution'])
          : null,
      habitatDetails: json['habitatDetails'] != null
          ? Habitat.fromJson(json['habitatDetails'])
          : null,
      activeSeasons: json['activeSeasons'] != null
          ? ActiveSeasons.fromJson(json['activeSeasons'])
          : null,
      behavior: json['behavior'] != null
          ? Behavior.fromJson(json['behavior'])
          : null,
      dietDetails: json['dietDetails'] != null
          ? Diet.fromJson(json['dietDetails'])
          : null,
      impactOnOrganisms: json['impactOnOrganisms'] != null
          ? ImpactOnOrganisms.fromJson(json['impactOnOrganisms'])
          : null,
      dangerDetails: json['dangerDetails'] != null
          ? DangerDetails.fromJson(json['dangerDetails'])
          : null,
      controlPrevention: json['controlPrevention'] != null
          ? ControlPrevention.fromJson(json['controlPrevention'])
          : null,
      safetyAdvice: json['safetyAdvice'] != null
          ? SafetyAdvice.fromJson(json['safetyAdvice'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'scientificName': scientificName,
      'description': description,
      'imagePath': imagePath,
      'identifiedAt': identifiedAt.toIso8601String(),
      'confidence': confidence,
      'characteristics': characteristics,
      'habitat': habitat,
      'diet': diet,
      'size': size,
      'isDangerous': isDangerous,
      // Propriétés optionnelles simples
      'family': family,
      'genus': genus,
      'dangerLevel': dangerLevel,
      'interestingFacts': interestingFacts,
      'conservationStatus': conservationStatus,
      'ecologicalImportance': ecologicalImportance,
      // Propriétés complexes - maintenant sérialisées
      'sizeInfo': sizeInfo?.toJson(),
      'distribution': distribution?.toJson(),
      'habitatDetails': habitatDetails?.toJson(),
      'activeSeasons': activeSeasons?.toJson(),
      'behavior': behavior?.toJson(),
      'dietDetails': dietDetails?.toJson(),
      'impactOnOrganisms': impactOnOrganisms?.toJson(),
      'dangerDetails': dangerDetails?.toJson(),
      'controlPrevention': controlPrevention?.toJson(),
      'safetyAdvice': safetyAdvice?.toJson(),
    };
  }

  /// Convertit un InsectModel en IdentificationResult pour afficher les détails complets
  IdentificationResult toIdentificationResult() {
    return IdentificationResult(
      id: id,
      name: name,
      scientificName: scientificName,
      description: description,
      imagePath: imagePath,
      confidence: confidence,
      characteristics: characteristics,
      habitat: habitat,
      diet: diet,
      size: size,
      isDangerous: isDangerous,
      identifiedAt: identifiedAt,
      // Utiliser les informations détaillées si disponibles
      family: family,
      genus: genus,
      sizeInfo: sizeInfo,
      distribution: distribution,
      habitatDetails: habitatDetails,
      activeSeasons: activeSeasons,
      behavior: behavior,
      dietDetails: dietDetails,
      impactOnOrganisms: impactOnOrganisms,
      dangerLevel: dangerLevel,
      dangerDetails: dangerDetails,
      controlPrevention: controlPrevention,
      safetyAdvice: safetyAdvice,
      interestingFacts: interestingFacts,
      conservationStatus: conservationStatus,
      ecologicalImportance: ecologicalImportance,
    );
  }
}
