// Classes pour organiser les informations détaillées
class SizeInfo {
  final String adultSize;
  final String larvaSize;
  final String eggSize;
  final String sizeComparison;

  SizeInfo({
    required this.adultSize,
    required this.larvaSize,
    required this.eggSize,
    required this.sizeComparison,
  });

  factory SizeInfo.fromJson(Map<String, dynamic> json) {
    return SizeInfo(
      adultSize: json['adultSize'] ?? '',
      larvaSize: json['larvaSize'] ?? '',
      eggSize: json['eggSize'] ?? '',
      sizeComparison: json['sizeComparison'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'adultSize': adultSize,
      'larvaSize': larvaSize,
      'eggSize': eggSize,
      'sizeComparison': sizeComparison,
    };
  }
}

class Distribution {
  final String globalRange;
  final List<String> regions;
  final List<String> climateZones;
  final String altitudeRange;

  Distribution({
    required this.globalRange,
    required this.regions,
    required this.climateZones,
    required this.altitudeRange,
  });

  factory Distribution.fromJson(Map<String, dynamic> json) {
    return Distribution(
      globalRange: json['globalRange'] ?? '',
      regions: List<String>.from(json['regions'] ?? []),
      climateZones: List<String>.from(json['climateZones'] ?? []),
      altitudeRange: json['altitudeRange'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'globalRange': globalRange,
      'regions': regions,
      'climateZones': climateZones,
      'altitudeRange': altitudeRange,
    };
  }
}

class Habitat {
  final String primaryHabitat;
  final List<String> secondaryHabitats;
  final String microhabitat;
  final String substratePreference;

  Habitat({
    required this.primaryHabitat,
    required this.secondaryHabitats,
    required this.microhabitat,
    required this.substratePreference,
  });

  factory Habitat.fromJson(Map<String, dynamic> json) {
    return Habitat(
      primaryHabitat: json['primaryHabitat'] ?? '',
      secondaryHabitats: List<String>.from(json['secondaryHabitats'] ?? []),
      microhabitat: json['microhabitat'] ?? '',
      substratePreference: json['substratePreference'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'primaryHabitat': primaryHabitat,
      'secondaryHabitats': secondaryHabitats,
      'microhabitat': microhabitat,
      'substratePreference': substratePreference,
    };
  }
}

class ActiveSeasons {
  final String peakActivity;
  final String breedingSeason;
  final String hibernation;
  final String emergenceTiming;

  ActiveSeasons({
    required this.peakActivity,
    required this.breedingSeason,
    required this.hibernation,
    required this.emergenceTiming,
  });

  factory ActiveSeasons.fromJson(Map<String, dynamic> json) {
    return ActiveSeasons(
      peakActivity: json['peakActivity'] ?? '',
      breedingSeason: json['breedingSeason'] ?? '',
      hibernation: json['hibernation'] ?? '',
      emergenceTiming: json['emergenceTiming'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'peakActivity': peakActivity,
      'breedingSeason': breedingSeason,
      'hibernation': hibernation,
      'emergenceTiming': emergenceTiming,
    };
  }
}

class Behavior {
  final String feedingBehavior;
  final String socialBehavior;
  final String defensiveBehavior;
  final String matingBehavior;

  Behavior({
    required this.feedingBehavior,
    required this.socialBehavior,
    required this.defensiveBehavior,
    required this.matingBehavior,
  });

  factory Behavior.fromJson(Map<String, dynamic> json) {
    return Behavior(
      feedingBehavior: json['feedingBehavior'] ?? '',
      socialBehavior: json['socialBehavior'] ?? '',
      defensiveBehavior: json['defensiveBehavior'] ?? '',
      matingBehavior: json['matingBehavior'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'feedingBehavior': feedingBehavior,
      'socialBehavior': socialBehavior,
      'defensiveBehavior': defensiveBehavior,
      'matingBehavior': matingBehavior,
    };
  }
}

class Diet {
  final String primaryFood;
  final List<String> secondaryFoods;
  final String feedingMethod;
  final String preyOrHost;

  Diet({
    required this.primaryFood,
    required this.secondaryFoods,
    required this.feedingMethod,
    required this.preyOrHost,
  });

  factory Diet.fromJson(Map<String, dynamic> json) {
    return Diet(
      primaryFood: json['primaryFood'] ?? '',
      secondaryFoods: List<String>.from(json['secondaryFoods'] ?? []),
      feedingMethod: json['feedingMethod'] ?? '',
      preyOrHost: json['preyOrHost'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'primaryFood': primaryFood,
      'secondaryFoods': secondaryFoods,
      'feedingMethod': feedingMethod,
      'preyOrHost': preyOrHost,
    };
  }
}

class ImpactOnHumans {
  final List<String> beneficialEffects;
  final List<String> harmfulEffects;
  final String economicImpact;
  final String healthImpact;

  ImpactOnHumans({
    required this.beneficialEffects,
    required this.harmfulEffects,
    required this.economicImpact,
    required this.healthImpact,
  });

  factory ImpactOnHumans.fromJson(Map<String, dynamic> json) {
    return ImpactOnHumans(
      beneficialEffects: List<String>.from(json['beneficialEffects'] ?? []),
      harmfulEffects: List<String>.from(json['harmfulEffects'] ?? []),
      economicImpact: json['economicImpact'] ?? '',
      healthImpact: json['healthImpact'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'beneficialEffects': beneficialEffects,
      'harmfulEffects': harmfulEffects,
      'economicImpact': economicImpact,
      'healthImpact': healthImpact,
    };
  }
}

class ImpactOnInsects {
  final List<String> predatorOf;
  final List<String> preyOf;
  final String competition;
  final String symbiosis;

  ImpactOnInsects({
    required this.predatorOf,
    required this.preyOf,
    required this.competition,
    required this.symbiosis,
  });

  factory ImpactOnInsects.fromJson(Map<String, dynamic> json) {
    return ImpactOnInsects(
      predatorOf: List<String>.from(json['predatorOf'] ?? []),
      preyOf: List<String>.from(json['preyOf'] ?? []),
      competition: json['competition'] ?? '',
      symbiosis: json['symbiosis'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'predatorOf': predatorOf,
      'preyOf': preyOf,
      'competition': competition,
      'symbiosis': symbiosis,
    };
  }
}

class ImpactOnAnimals {
  final String vertebrateInteractions;
  final String pollinationServices;
  final String foodWebRole;
  final String ecosystemServices;

  ImpactOnAnimals({
    required this.vertebrateInteractions,
    required this.pollinationServices,
    required this.foodWebRole,
    required this.ecosystemServices,
  });

  factory ImpactOnAnimals.fromJson(Map<String, dynamic> json) {
    return ImpactOnAnimals(
      vertebrateInteractions: json['vertebrateInteractions'] ?? '',
      pollinationServices: json['pollinationServices'] ?? '',
      foodWebRole: json['foodWebRole'] ?? '',
      ecosystemServices: json['ecosystemServices'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vertebrateInteractions': vertebrateInteractions,
      'pollinationServices': pollinationServices,
      'foodWebRole': foodWebRole,
      'ecosystemServices': ecosystemServices,
    };
  }
}

class ImpactOnPlants {
  final String plantDamage;
  final String pollinationRole;
  final String seedDispersal;
  final String plantRelationships;

  ImpactOnPlants({
    required this.plantDamage,
    required this.pollinationRole,
    required this.seedDispersal,
    required this.plantRelationships,
  });

  factory ImpactOnPlants.fromJson(Map<String, dynamic> json) {
    return ImpactOnPlants(
      plantDamage: json['plantDamage'] ?? '',
      pollinationRole: json['pollinationRole'] ?? '',
      seedDispersal: json['seedDispersal'] ?? '',
      plantRelationships: json['plantRelationships'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'plantDamage': plantDamage,
      'pollinationRole': pollinationRole,
      'seedDispersal': seedDispersal,
      'plantRelationships': plantRelationships,
    };
  }
}

class ImpactOnOrganisms {
  final ImpactOnHumans impactOnHumans;
  final ImpactOnInsects impactOnInsects;
  final ImpactOnAnimals impactOnAnimals;
  final ImpactOnPlants impactOnPlants;

  ImpactOnOrganisms({
    required this.impactOnHumans,
    required this.impactOnInsects,
    required this.impactOnAnimals,
    required this.impactOnPlants,
  });

  factory ImpactOnOrganisms.fromJson(Map<String, dynamic> json) {
    return ImpactOnOrganisms(
      impactOnHumans: ImpactOnHumans.fromJson(json['impactOnHumans'] ?? {}),
      impactOnInsects: ImpactOnInsects.fromJson(json['impactOnInsects'] ?? {}),
      impactOnAnimals: ImpactOnAnimals.fromJson(json['impactOnAnimals'] ?? {}),
      impactOnPlants: ImpactOnPlants.fromJson(json['impactOnPlants'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'impactOnHumans': impactOnHumans.toJson(),
      'impactOnInsects': impactOnInsects.toJson(),
      'impactOnAnimals': impactOnAnimals.toJson(),
      'impactOnPlants': impactOnPlants.toJson(),
    };
  }
}

class DangerDetails {
  final String biteStingRisk;
  final String venomToxicity;
  final String diseaseTransmission;
  final String allergicReactions;

  DangerDetails({
    required this.biteStingRisk,
    required this.venomToxicity,
    required this.diseaseTransmission,
    required this.allergicReactions,
  });

  factory DangerDetails.fromJson(Map<String, dynamic> json) {
    return DangerDetails(
      biteStingRisk: json['biteStingRisk'] ?? '',
      venomToxicity: json['venomToxicity'] ?? '',
      diseaseTransmission: json['diseaseTransmission'] ?? '',
      allergicReactions: json['allergicReactions'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'biteStingRisk': biteStingRisk,
      'venomToxicity': venomToxicity,
      'diseaseTransmission': diseaseTransmission,
      'allergicReactions': allergicReactions,
    };
  }
}

class ControlPrevention {
  final List<String> preventionMethods;
  final List<String> controlMethods;
  final String biologicalControl;
  final String chemicalControl;
  final String integratedManagement;

  ControlPrevention({
    required this.preventionMethods,
    required this.controlMethods,
    required this.biologicalControl,
    required this.chemicalControl,
    required this.integratedManagement,
  });

  factory ControlPrevention.fromJson(Map<String, dynamic> json) {
    return ControlPrevention(
      preventionMethods: List<String>.from(json['preventionMethods'] ?? []),
      controlMethods: List<String>.from(json['controlMethods'] ?? []),
      biologicalControl: json['biologicalControl'] ?? '',
      chemicalControl: json['chemicalControl'] ?? '',
      integratedManagement: json['integratedManagement'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'preventionMethods': preventionMethods,
      'controlMethods': controlMethods,
      'biologicalControl': biologicalControl,
      'chemicalControl': chemicalControl,
      'integratedManagement': integratedManagement,
    };
  }
}

class SafetyAdvice {
  final List<String> immediateActions;
  final String firstAid;
  final String whenToSeekHelp;
  final String protectiveMeasures;

  SafetyAdvice({
    required this.immediateActions,
    required this.firstAid,
    required this.whenToSeekHelp,
    required this.protectiveMeasures,
  });

  factory SafetyAdvice.fromJson(Map<String, dynamic> json) {
    return SafetyAdvice(
      immediateActions: List<String>.from(json['immediateActions'] ?? []),
      firstAid: json['firstAid'] ?? '',
      whenToSeekHelp: json['whenToSeekHelp'] ?? '',
      protectiveMeasures: json['protectiveMeasures'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'immediateActions': immediateActions,
      'firstAid': firstAid,
      'whenToSeekHelp': whenToSeekHelp,
      'protectiveMeasures': protectiveMeasures,
    };
  }
}

class IdentificationResult {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final String imagePath;
  final double confidence;
  final List<String> characteristics;
  final String habitat;
  final String diet;
  final String size;
  final bool isDangerous;
  final DateTime identifiedAt;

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

  IdentificationResult({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.imagePath,
    required this.confidence,
    required this.characteristics,
    required this.habitat,
    required this.diet,
    required this.size,
    required this.isDangerous,
    required this.identifiedAt,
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

  // Données mockées pour les tests
  static List<IdentificationResult> getMockResults() {
    return [
      IdentificationResult(
        id: '1',
        name: 'Coccinelle à sept points',
        scientificName: 'Coccinella septempunctata',
        description:
            'La coccinelle à sept points est un petit coléoptère de la famille des Coccinellidés. Elle est facilement reconnaissable par ses élytres rouges ornés de sept points noirs.',
        imagePath: '',
        confidence: 0.95,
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
        identifiedAt: DateTime.now(),
        // Informations détaillées ajoutées
        family: 'Coccinellidés',
        genus: 'Coccinella',
        sizeInfo: SizeInfo(
          adultSize: '5-8 mm',
          larvaSize: '8-12 mm',
          eggSize: '0.3-0.5 mm',
          sizeComparison: 'Taille d\'un grain de riz',
        ),
        distribution: Distribution(
          globalRange: 'Europe, Asie, Amérique du Nord',
          regions: ['Europe', 'Asie tempérée', 'Amérique du Nord'],
          climateZones: ['Tempéré', 'Continental'],
          altitudeRange: '0-2500m',
        ),
        habitatDetails: Habitat(
          primaryHabitat: 'Jardins et cultures',
          secondaryHabitats: ['Prairies', 'Parcs', 'Zones agricoles'],
          microhabitat: 'Sur les plantes infestées de pucerons',
          substratePreference: 'Feuilles et tiges',
        ),
        activeSeasons: ActiveSeasons(
          peakActivity: 'Printemps et été (avril-septembre)',
          breedingSeason: 'Mai-juillet',
          hibernation: 'Sous les pierres et écorces en hiver',
          emergenceTiming: 'Mars-avril selon la température',
        ),
        behavior: Behavior(
          feedingBehavior: 'Prédateur actif de pucerons',
          socialBehavior:
              'Solitaire, parfois en groupes lors de l\'hibernation',
          defensiveBehavior:
              'Thanatose (fait le mort), sécrète un liquide répulsif',
          matingBehavior: 'Accouplement au printemps',
        ),
        dietDetails: Diet(
          primaryFood: 'Pucerons',
          secondaryFoods: ['Cochenilles', 'Acariens', 'Œufs d\'insectes'],
          feedingMethod: 'Mastication',
          preyOrHost: 'Pucerons verts et noirs',
        ),
        impactOnOrganisms: ImpactOnOrganisms(
          impactOnHumans: ImpactOnHumans(
            beneficialEffects: [
              'Contrôle biologique des pucerons',
              'Réduction des pesticides',
            ],
            harmfulEffects: [],
            economicImpact: 'Très bénéfique pour l\'agriculture',
            healthImpact: 'Aucun impact négatif',
          ),
          impactOnInsects: ImpactOnInsects(
            predatorOf: ['Pucerons', 'Cochenilles', 'Acariens'],
            preyOf: ['Oiseaux', 'Araignées'],
            competition: 'Avec d\'autres prédateurs de pucerons',
            symbiosis: 'Aucune relation symbiotique connue',
          ),
          impactOnAnimals: ImpactOnAnimals(
            vertebrateInteractions: 'Proie pour les oiseaux insectivores',
            pollinationServices: 'Aucun',
            foodWebRole: 'Prédateur secondaire',
            ecosystemServices: 'Contrôle des populations de pucerons',
          ),
          impactOnPlants: ImpactOnPlants(
            plantDamage: 'Aucun dommage',
            pollinationRole: 'Pollinisation accidentelle mineure',
            seedDispersal: 'Aucun',
            plantRelationships: 'Protège les plantes des pucerons',
          ),
        ),
        dangerLevel: 'aucun',
        controlPrevention: ControlPrevention(
          preventionMethods: [
            'Préservation des habitats naturels',
            'Éviter les pesticides',
          ],
          controlMethods: ['Aucun contrôle nécessaire - espèce bénéfique'],
          biologicalControl:
              'Espèce utilisée comme agent de contrôle biologique',
          chemicalControl: 'Non recommandé',
          integratedManagement: 'Protection et encouragement de l\'espèce',
        ),
        safetyAdvice: SafetyAdvice(
          immediateActions: ['Aucune action nécessaire'],
          firstAid: 'Aucun soin requis',
          whenToSeekHelp: 'Jamais - espèce totalement inoffensive',
          protectiveMeasures: 'Aucune protection nécessaire',
        ),
        interestingFacts: [
          'Une coccinelle peut manger jusqu\'à 5000 pucerons dans sa vie',
          'Elles hibernent en groupes sous les pierres',
          'Le nombre de points ne correspond pas à l\'âge',
          'Elles peuvent voler jusqu\'à 120 km pour trouver de la nourriture',
        ],
        conservationStatus: 'Préoccupation mineure',
        ecologicalImportance:
            'Prédateur clé dans le contrôle des populations de pucerons',
      ),
      IdentificationResult(
        id: '2',
        name: 'Abeille domestique',
        scientificName: 'Apis mellifera',
        description:
            'L\'abeille domestique est un insecte social de la famille des Apidés. Elle joue un rôle crucial dans la pollinisation des plantes.',
        imagePath: '',
        confidence: 0.88,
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
        identifiedAt: DateTime.now(),
        // Informations détaillées ajoutées
        family: 'Apidés',
        genus: 'Apis',
        sizeInfo: SizeInfo(
          adultSize: '12-15 mm',
          larvaSize: '15-20 mm',
          eggSize: '1.5 mm',
          sizeComparison: 'Taille d\'un ongle',
        ),
        distribution: Distribution(
          globalRange: 'Mondiale (introduite par l\'homme)',
          regions: ['Tous les continents sauf Antarctique'],
          climateZones: ['Tempéré', 'Subtropical', 'Tropical'],
          altitudeRange: '0-3000m',
        ),
        habitatDetails: Habitat(
          primaryHabitat: 'Ruches artificielles',
          secondaryHabitats: ['Cavités naturelles', 'Jardins', 'Prairies'],
          microhabitat: 'Fleurs pour butinage',
          substratePreference: 'Surfaces planes pour la ruche',
        ),
        activeSeasons: ActiveSeasons(
          peakActivity: 'Printemps et été (mars-octobre)',
          breedingSeason: 'Printemps-été',
          hibernation: 'Grappe hivernale dans la ruche',
          emergenceTiming: 'Dépend de la température et des fleurs',
        ),
        behavior: Behavior(
          feedingBehavior: 'Butinage collectif organisé',
          socialBehavior:
              'Eusocial - colonie avec reine, ouvrières, faux-bourdons',
          defensiveBehavior: 'Piqûre défensive, phéromones d\'alarme',
          matingBehavior: 'Vol nuptial de la reine',
        ),
        dietDetails: Diet(
          primaryFood: 'Nectar',
          secondaryFoods: ['Pollen', 'Miellat', 'Eau'],
          feedingMethod: 'Aspiration du nectar',
          preyOrHost: 'Aucun - espèce végétarienne',
        ),
        impactOnOrganisms: ImpactOnOrganisms(
          impactOnHumans: ImpactOnHumans(
            beneficialEffects: [
              'Pollinisation des cultures',
              'Production de miel',
              'Production de cire',
            ],
            harmfulEffects: ['Piqûres allergiques possibles'],
            economicImpact:
                'Très bénéfique - milliards d\'euros en pollinisation',
            healthImpact: 'Généralement positif, risque allergique rare',
          ),
          impactOnInsects: ImpactOnInsects(
            predatorOf: [],
            preyOf: ['Frelons', 'Oiseaux insectivores'],
            competition:
                'Avec d\'autres pollinisateurs pour les ressources florales',
            symbiosis: 'Mutualisme avec les plantes à fleurs',
          ),
          impactOnAnimals: ImpactOnAnimals(
            vertebrateInteractions: 'Proie pour certains oiseaux et mammifères',
            pollinationServices: 'Service écosystémique majeur',
            foodWebRole: 'Pollinisateur primaire',
            ecosystemServices:
                'Pollinisation, maintien de la biodiversité végétale',
          ),
          impactOnPlants: ImpactOnPlants(
            plantDamage: 'Aucun dommage',
            pollinationRole: 'Pollinisateur principal de nombreuses espèces',
            seedDispersal: 'Indirect via la pollinisation',
            plantRelationships:
                'Mutualisme obligatoire avec les plantes à fleurs',
          ),
        ),
        dangerLevel: 'faible',
        dangerDetails: DangerDetails(
          biteStingRisk: 'Piqûre possible si menacée',
          venomToxicity: 'Venin peu toxique sauf allergie',
          diseaseTransmission: 'Aucune maladie transmise',
          allergicReactions: 'Possible chez les personnes sensibles',
        ),
        controlPrevention: ControlPrevention(
          preventionMethods: [
            'Éviter les gestes brusques près des ruches',
            'Porter des vêtements clairs',
          ],
          controlMethods: ['Aucun contrôle nécessaire - espèce bénéfique'],
          biologicalControl: 'Protection de l\'espèce recommandée',
          chemicalControl: 'Interdit - espèce protégée',
          integratedManagement: 'Apiculture durable et protection des habitats',
        ),
        safetyAdvice: SafetyAdvice(
          immediateActions: ['Rester calme', 'Éviter les mouvements brusques'],
          firstAid: 'Retirer le dard, appliquer de la glace',
          whenToSeekHelp: 'En cas de réaction allergique ou piqûres multiples',
          protectiveMeasures: 'Vêtements longs près des ruches',
        ),
        interestingFacts: [
          'Une abeille visite 50-100 fleurs par sortie',
          'Elle communique par la danse des abeilles',
          'Une colonie peut compter 60 000 abeilles',
          'Elle parcourt 6 km pour 1g de miel',
        ],
        conservationStatus: 'Préoccupation majeure - déclin mondial',
        ecologicalImportance:
            'Pollinisateur essentiel pour 1/3 de notre alimentation',
      ),
      IdentificationResult(
        id: '3',
        name: 'Papillon Monarque',
        scientificName: 'Danaus plexippus',
        description:
            'Le papillon Monarque est célèbre pour ses migrations spectaculaires. Ses ailes orange vif avec des bordures noires le rendent facilement identifiable.',
        imagePath: '',
        confidence: 0.92,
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
        identifiedAt: DateTime.now(),
        // Informations détaillées ajoutées
        family: 'Nymphalidés',
        genus: 'Danaus',
        sizeInfo: SizeInfo(
          adultSize: '8-10 cm d\'envergure',
          larvaSize: '25-45 mm',
          eggSize: '1.2 mm',
          sizeComparison: 'Envergure d\'une main d\'enfant',
        ),
        distribution: Distribution(
          globalRange: 'Amérique du Nord, migrations vers le Mexique',
          regions: [
            'Amérique du Nord',
            'Mexique',
            'Australie',
            'Nouvelle-Zélande',
          ],
          climateZones: ['Tempéré', 'Subtropical'],
          altitudeRange: '0-3000m',
        ),
        habitatDetails: Habitat(
          primaryHabitat: 'Prairies fleuries',
          secondaryHabitats: ['Jardins', 'Parcs', 'Zones de migration'],
          microhabitat: 'Fleurs pour nectar, asclépiades pour ponte',
          substratePreference: 'Plantes d\'asclépiade',
        ),
        activeSeasons: ActiveSeasons(
          peakActivity: 'Été et automne (juin-octobre)',
          breedingSeason: 'Printemps-été',
          hibernation: 'Migration hivernale vers le Mexique',
          emergenceTiming: 'Printemps selon la température',
        ),
        behavior: Behavior(
          feedingBehavior: 'Butinage diurne sur fleurs variées',
          socialBehavior: 'Solitaire, rassemblements lors des migrations',
          defensiveBehavior:
              'Toxicité acquise des asclépiades, coloration aposématique',
          matingBehavior: 'Parade nuptiale avec phéromones',
        ),
        dietDetails: Diet(
          primaryFood: 'Nectar de fleurs',
          secondaryFoods: ['Fruits fermentés', 'Minéraux du sol'],
          feedingMethod: 'Aspiration avec proboscis',
          preyOrHost: 'Asclépiades (chenilles uniquement)',
        ),
        impactOnOrganisms: ImpactOnOrganisms(
          impactOnHumans: ImpactOnHumans(
            beneficialEffects: [
              'Pollinisation',
              'Valeur esthétique et éducative',
            ],
            harmfulEffects: [],
            economicImpact: 'Positif pour l\'écotourisme',
            healthImpact: 'Aucun impact négatif',
          ),
          impactOnInsects: ImpactOnInsects(
            predatorOf: [],
            preyOf: ['Oiseaux (certaines espèces)', 'Araignées'],
            competition: 'Avec d\'autres pollinisateurs',
            symbiosis: 'Mutualisme avec les plantes à fleurs',
          ),
          impactOnAnimals: ImpactOnAnimals(
            vertebrateInteractions:
                'Évité par la plupart des prédateurs (toxique)',
            pollinationServices: 'Pollinisation de diverses fleurs',
            foodWebRole: 'Pollinisateur, proie occasionnelle',
            ecosystemServices: 'Pollinisation, indicateur de santé écologique',
          ),
          impactOnPlants: ImpactOnPlants(
            plantDamage: 'Chenilles consomment les asclépiades',
            pollinationRole: 'Pollinisateur efficace de nombreuses espèces',
            seedDispersal: 'Aucun',
            plantRelationships: 'Dépendance obligatoire aux asclépiades',
          ),
        ),
        dangerLevel: 'aucun',
        controlPrevention: ControlPrevention(
          preventionMethods: [
            'Protection des habitats d\'asclépiades',
            'Corridors de migration',
          ],
          controlMethods: ['Aucun contrôle nécessaire - espèce bénéfique'],
          biologicalControl: 'Protection de l\'espèce recommandée',
          chemicalControl: 'Éviter les pesticides sur les asclépiades',
          integratedManagement:
              'Conservation des habitats et routes migratoires',
        ),
        safetyAdvice: SafetyAdvice(
          immediateActions: ['Aucune action nécessaire'],
          firstAid: 'Aucun soin requis',
          whenToSeekHelp: 'Jamais - espèce totalement inoffensive',
          protectiveMeasures: 'Aucune protection nécessaire',
        ),
        interestingFacts: [
          'Migre sur 4000 km vers le Mexique',
          'Utilise le soleil et le champ magnétique pour naviguer',
          'Vit 8 mois (génération migratrice) vs 6 semaines (autres)',
          'Les chenilles accumulent des toxines des asclépiades',
        ],
        conservationStatus: 'Préoccupation majeure - déclin des populations',
        ecologicalImportance:
            'Espèce emblématique de la migration et pollinisateur important',
      ),
    ];
  }

  static IdentificationResult getRandomMockResult() {
    final results = getMockResults();
    results.shuffle();
    return results.first.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      identifiedAt: DateTime.now(),
    );
  }

  /// Crée une instance IdentificationResult à partir d'un JSON
  factory IdentificationResult.fromJson(Map<String, dynamic> json) {
    return IdentificationResult(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: json['name'] ?? '',
      scientificName: json['scientific_name'] ?? '',
      description: json['description'] ?? '',
      imagePath: '', // Sera défini plus tard
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      characteristics: _extractCharacteristics(json),
      habitat: json['habitats'] ?? '',
      diet: _extractDiet(json),
      size: _extractSizeFromJson(json),
      isDangerous: _isDangerousFromJson(json),
      identifiedAt: DateTime.now(),
      // Propriétés étendues
      family: json['family'] ?? '',
      genus: json['genus'] ?? '',
      sizeInfo: _extractSizeInfo(json),
      distribution: _extractDistribution(json),
      habitatDetails: _extractHabitat(json),
      activeSeasons: _extractActiveSeasons(json),
      behavior: _extractBehavior(json),
      dietDetails: _extractDietDetails(json),
      impactOnOrganisms: _extractImpactOnOrganisms(json),
      dangerLevel: _extractDangerLevel(json),
      dangerDetails: _extractDangerDetails(json),
      controlPrevention: _extractControlPrevention(json),
      safetyAdvice: _extractSafetyAdvice(json),
      interestingFacts: _extractInterestingFacts(json),
      conservationStatus: _extractConservationStatus(json),
      ecologicalImportance: _extractEcologicalImportance(json),
    );
  }

  /// Extrait la taille à partir du JSON
  static String _extractSizeFromJson(Map<String, dynamic> json) {
    final sizeAtAges = json['size_at_different_ages'];
    if (sizeAtAges is Map<String, dynamic>) {
      final adult = sizeAtAges['adult'] ?? '';
      if (adult.isNotEmpty) return adult;
    }
    return 'Taille non spécifiée';
  }

  /// Détermine si l'insecte est dangereux
  static bool _isDangerousFromJson(Map<String, dynamic> json) {
    final safetyAdvice = json['safety_advice'] ?? '';
    return safetyAdvice.toLowerCase().contains('danger') ||
        safetyAdvice.toLowerCase().contains('attention') ||
        safetyAdvice.toLowerCase().contains('éviter');
  }

  /// Extrait les informations de taille
  static SizeInfo? _extractSizeInfo(Map<String, dynamic> json) {
    final sizeAtAges = json['size_at_different_ages'];
    if (sizeAtAges is Map<String, dynamic>) {
      final adultSize = sizeAtAges['adult'] ?? '';
      final larvaSize = sizeAtAges['larva'] ?? '';
      final juvenileSize = sizeAtAges['juvenile'] ?? '';

      return SizeInfo(
        adultSize: adultSize,
        larvaSize: larvaSize,
        eggSize: juvenileSize.isNotEmpty ? juvenileSize : 'Très petite (< 1mm)',
        sizeComparison: adultSize.isNotEmpty
            ? 'Adulte: $adultSize${larvaSize.isNotEmpty ? ', Larve: $larvaSize' : ''}'
            : '',
      );
    }
    return null;
  }

  /// Extrait les informations de distribution
  static Distribution? _extractDistribution(Map<String, dynamic> json) {
    final globalDist = json['global_distribution'] ?? '';
    if (globalDist.isNotEmpty) {
      // Extraire les régions depuis la description de distribution
      final regions = <String>[];
      final lowerDist = globalDist.toLowerCase();

      if (lowerDist.contains('europe')) regions.add('Europe');
      if (lowerDist.contains('asie')) regions.add('Asie');
      if (lowerDist.contains('afrique')) regions.add('Afrique');
      if (lowerDist.contains('amérique')) regions.add('Amérique');
      if (lowerDist.contains('océanie')) regions.add('Océanie');
      if (lowerDist.contains('france')) regions.add('France');
      if (lowerDist.contains('méditerranée')) {
        regions.add('Bassin méditerranéen');
      }

      // Extraire les zones climatiques
      final climateZones = <String>[];
      if (lowerDist.contains('tempéré')) climateZones.add('Tempéré');
      if (lowerDist.contains('tropical')) climateZones.add('Tropical');
      if (lowerDist.contains('subtropical')) climateZones.add('Subtropical');
      if (lowerDist.contains('méditerranéen')) {
        climateZones.add('Méditerranéen');
      }
      if (lowerDist.contains('continental')) climateZones.add('Continental');

      return Distribution(
        globalRange: globalDist,
        regions: regions,
        climateZones: climateZones,
        altitudeRange: lowerDist.contains('montagne') ? '0-2000m' : '0-1000m',
      );
    }
    return null;
  }

  /// Extrait les informations d'habitat
  static Habitat? _extractHabitat(Map<String, dynamic> json) {
    final habitats = json['habitats'] ?? '';
    if (habitats.isNotEmpty) {
      return Habitat(
        primaryHabitat: habitats,
        secondaryHabitats: [],
        microhabitat: '',
        substratePreference: '',
      );
    }
    return null;
  }

  /// Extrait les saisons d'activité
  static ActiveSeasons? _extractActiveSeasons(Map<String, dynamic> json) {
    final seasons = json['active_seasons'] ?? '';
    if (seasons.isNotEmpty) {
      final lowerSeasons = seasons.toLowerCase();

      // Déterminer la saison de reproduction
      String breedingSeason = '';
      if (lowerSeasons.contains('printemps')) {
        breedingSeason = 'Printemps';
      } else if (lowerSeasons.contains('été')) {
        breedingSeason = 'Été';
      } else if (lowerSeasons.contains('automne')) {
        breedingSeason = 'Automne';
      } else {
        breedingSeason = 'Variable selon l\'espèce';
      }

      // Déterminer l'hibernation
      String hibernation = '';
      if (lowerSeasons.contains('hiver')) {
        hibernation = 'Inactive en hiver';
      } else {
        hibernation =
            'Peut être active toute l\'année dans les régions chaudes';
      }

      return ActiveSeasons(
        peakActivity: seasons,
        breedingSeason: breedingSeason,
        hibernation: hibernation,
        emergenceTiming: lowerSeasons.contains('printemps')
            ? 'Émergence au printemps'
            : 'Variable selon les conditions',
      );
    }
    return null;
  }

  /// Extrait l'impact sur les organismes
  static ImpactOnOrganisms? _extractImpactOnOrganisms(
    Map<String, dynamic> json,
  ) {
    final impact = json['impact_on_organisms'];
    if (impact is Map<String, dynamic>) {
      return ImpactOnOrganisms(
        impactOnHumans: ImpactOnHumans(
          beneficialEffects: [],
          harmfulEffects: [],
          economicImpact: impact['humans'] ?? '',
          healthImpact: impact['humans'] ?? '',
        ),
        impactOnInsects: ImpactOnInsects(
          predatorOf: [],
          preyOf: [],
          competition: impact['insects'] ?? '',
          symbiosis: '',
        ),
        impactOnAnimals: ImpactOnAnimals(
          vertebrateInteractions: impact['animals'] ?? '',
          pollinationServices: '',
          foodWebRole: '',
          ecosystemServices: '',
        ),
        impactOnPlants: ImpactOnPlants(
          plantDamage: '',
          pollinationRole: '',
          seedDispersal: '',
          plantRelationships: '',
        ),
      );
    }
    return null;
  }

  /// Extrait le niveau de danger
  static String? _extractDangerLevel(Map<String, dynamic> json) {
    final safetyAdvice = json['safety_advice'] ?? '';
    if (safetyAdvice.toLowerCase().contains('très dangereux')) {
      return 'Très dangereux';
    } else if (safetyAdvice.toLowerCase().contains('dangereux')) {
      return 'Dangereux';
    } else if (safetyAdvice.toLowerCase().contains('attention')) {
      return 'Attention requise';
    }
    return 'Inoffensif';
  }

  /// Extrait les détails de danger
  static DangerDetails? _extractDangerDetails(Map<String, dynamic> json) {
    final safetyAdvice = json['safety_advice'] ?? '';
    if (safetyAdvice.isNotEmpty) {
      return DangerDetails(
        biteStingRisk: safetyAdvice,
        venomToxicity: '',
        diseaseTransmission: '',
        allergicReactions: '',
      );
    }
    return null;
  }

  /// Extrait les méthodes de contrôle et prévention
  static ControlPrevention? _extractControlPrevention(
    Map<String, dynamic> json,
  ) {
    final controlMethods = json['control_methods'] ?? '';
    final prevention = json['prevention'] ?? '';

    if (controlMethods.isNotEmpty || prevention.isNotEmpty) {
      return ControlPrevention(
        preventionMethods: prevention.isNotEmpty ? [prevention] : [],
        controlMethods: controlMethods.isNotEmpty ? [controlMethods] : [],
        biologicalControl: '',
        chemicalControl: '',
        integratedManagement: '',
      );
    }
    return null;
  }

  /// Extrait les conseils de sécurité
  static SafetyAdvice? _extractSafetyAdvice(Map<String, dynamic> json) {
    final safetyAdvice = json['safety_advice'] ?? '';
    if (safetyAdvice.isNotEmpty) {
      return SafetyAdvice(
        immediateActions: [safetyAdvice],
        firstAid: safetyAdvice,
        whenToSeekHelp: 'En cas de réaction allergique',
        protectiveMeasures: safetyAdvice,
      );
    }
    return null;
  }

  /// Extrait les caractéristiques de l'insecte
  static List<String> _extractCharacteristics(Map<String, dynamic> json) {
    final description = json['description'] ?? '';
    final characteristics = <String>[];

    // Extraire des caractéristiques basiques de la description
    if (description.isNotEmpty) {
      // Ajouter des caractéristiques génériques basées sur la famille/genre
      final family = json['family'] ?? '';
      final genus = json['genus'] ?? '';

      if (family.isNotEmpty) {
        characteristics.add('Famille: $family');
      }
      if (genus.isNotEmpty) {
        characteristics.add('Genre: $genus');
      }

      // Ajouter des caractéristiques basées sur la taille
      final sizeInfo = json['size_at_different_ages'];
      if (sizeInfo is Map<String, dynamic>) {
        final adult = sizeInfo['adult'] ?? '';
        if (adult.isNotEmpty) {
          characteristics.add('Taille adulte: $adult');
        }
      }
    }

    return characteristics;
  }

  /// Extrait l'alimentation de l'insecte
  static String _extractDiet(Map<String, dynamic> json) {
    // D'abord, vérifier si le champ 'diet' existe directement dans le JSON
    final directDiet = json['diet'];
    if (directDiet != null && directDiet.toString().isNotEmpty) {
      return directDiet.toString();
    }

    // Sinon, analyser la description pour extraire l'alimentation
    final description = json['description'] ?? '';

    // Rechercher des mots-clés liés à l'alimentation dans la description
    if (description.toLowerCase().contains('nectar')) {
      return 'Nectar et pollen';
    } else if (description.toLowerCase().contains('sang')) {
      return 'Sang (hématophage)';
    } else if (description.toLowerCase().contains('feuille')) {
      return 'Feuilles et végétaux';
    } else if (description.toLowerCase().contains('prédateur')) {
      return 'Autres insectes (prédateur)';
    } else if (description.toLowerCase().contains('détritus')) {
      return 'Matière organique en décomposition';
    }

    return 'Alimentation variée';
  }

  /// Extrait le comportement de l'insecte
  static Behavior? _extractBehavior(Map<String, dynamic> json) {
    final description = json['description'] ?? '';
    if (description.isNotEmpty) {
      return Behavior(
        feedingBehavior: description.contains('nectar')
            ? 'Butinage'
            : 'Variable selon l\'espèce',
        socialBehavior: 'Variable selon l\'espèce',
        defensiveBehavior: 'Fuite ou camouflage',
        matingBehavior: 'Reproduction saisonnière',
      );
    }
    return null;
  }

  /// Extrait les détails de l'alimentation
  static Diet? _extractDietDetails(Map<String, dynamic> json) {
    final description = json['description'] ?? '';
    if (description.isNotEmpty) {
      return Diet(
        primaryFood: _extractDiet(json),
        secondaryFoods: [],
        feedingMethod: 'Variable selon l\'espèce',
        preyOrHost: description.contains('prédateur') ? 'Autres insectes' : '',
      );
    }
    return null;
  }

  /// Extrait les faits intéressants
  static List<String> _extractInterestingFacts(Map<String, dynamic> json) {
    final facts = <String>[];

    // D'abord, essayer d'extraire depuis le champ JSON dédié
    final jsonFacts = json['interesting_facts'] ?? '';
    if (jsonFacts.isNotEmpty) {
      // Si c'est une chaîne, la diviser en points
      if (jsonFacts is String) {
        final factsList = jsonFacts
            .split('.')
            .where((fact) => fact.trim().isNotEmpty);
        facts.addAll(factsList.map((fact) => fact.trim()));
      }
    }

    // Si pas de faits spécifiques, ajouter des faits basés sur la famille
    if (facts.isEmpty) {
      final description = json['description'] ?? '';
      final family = json['family'] ?? '';

      if (family.toLowerCase().contains('lepidoptera')) {
        facts.add(
          'Subit une métamorphose complète (œuf → larve → chrysalide → adulte)',
        );
        facts.add('Les ailes sont couvertes d\'écailles microscopiques');
      } else if (family.toLowerCase().contains('diptera')) {
        facts.add('Possède une seule paire d\'ailes fonctionnelles');
        facts.add('Les balanciers remplacent la seconde paire d\'ailes');
      } else if (family.toLowerCase().contains('hymenoptera')) {
        facts.add('Joue un rôle crucial dans la pollinisation');
        facts.add('Certaines espèces vivent en société organisée');
      }

      // Ajouter un fait général si aucun spécifique n'est trouvé
      if (facts.isEmpty && description.isNotEmpty) {
        facts.add(
          'Fait partie de l\'écosystème local et contribue à la biodiversité',
        );
      }
    }

    return facts;
  }

  /// Extrait le statut de conservation
  static String _extractConservationStatus(Map<String, dynamic> json) {
    final conservationStatus = json['conservation_status'] ?? '';
    if (conservationStatus.isNotEmpty) {
      return conservationStatus;
    }

    // Statut par défaut si non spécifié
    return 'Préoccupation mineure (données insuffisantes)';
  }

  /// Extrait l'importance écologique
  static String _extractEcologicalImportance(Map<String, dynamic> json) {
    final ecologicalImportance = json['ecological_importance'] ?? '';
    if (ecologicalImportance.isNotEmpty) {
      return ecologicalImportance;
    }

    // Fallback basé sur la description et la famille
    final description = json['description'] ?? '';
    final family = json['family'] ?? '';

    if (description.toLowerCase().contains('pollinisateur') ||
        family.toLowerCase().contains('apidae')) {
      return 'Pollinisateur important pour la reproduction des plantes';
    } else if (description.toLowerCase().contains('prédateur')) {
      return 'Contrôle naturel des populations d\'autres insectes';
    } else if (description.toLowerCase().contains('décomposeur')) {
      return 'Contribue au recyclage de la matière organique';
    }

    return 'Contribue à l\'équilibre de l\'écosystème local';
  }

  IdentificationResult copyWith({
    String? id,
    String? name,
    String? scientificName,
    String? description,
    String? imagePath,
    double? confidence,
    List<String>? characteristics,
    String? habitat,
    String? diet,
    String? size,
    bool? isDangerous,
    DateTime? identifiedAt,
  }) {
    return IdentificationResult(
      id: id ?? this.id,
      name: name ?? this.name,
      scientificName: scientificName ?? this.scientificName,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      confidence: confidence ?? this.confidence,
      characteristics: characteristics ?? this.characteristics,
      habitat: habitat ?? this.habitat,
      diet: diet ?? this.diet,
      size: size ?? this.size,
      isDangerous: isDangerous ?? this.isDangerous,
      identifiedAt: identifiedAt ?? this.identifiedAt,
    );
  }
}
