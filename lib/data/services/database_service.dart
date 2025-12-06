import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/insect_model.dart';
import '../models/collection_model.dart';
import '../models/identification_result.dart';
import '../../core/utils/logger.dart';

/// Service de base de données SQLite pour la persistance des données
/// Responsabilité : Gestion de la base de données locale avec SQLite
class DatabaseService {
  static const String _databaseName = 'insect_app.db';
  static const int _databaseVersion = 1;

  // Tables
  static const String _tableInsects = 'insects';
  static const String _tableCollections = 'collections';
  static const String _tableCollectionInsects = 'collection_insects';

  Database? _database;

  /// Obtient l'instance de la base de données
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Initialise la base de données
  Future<Database> _initDatabase() async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, _databaseName);

      Logger.info('📊 Initialisation de la base de données: $path');

      return await openDatabase(
        path,
        version: _databaseVersion,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      );
    } catch (e) {
      Logger.error(
        '❌ Erreur lors de l\'initialisation de la base de données: $e',
      );
      rethrow;
    }
  }

  /// Crée les tables lors de la première installation
  Future<void> _onCreate(Database db, int version) async {
    try {
      Logger.info('🏗️ Création des tables de la base de données');

      // Table des insectes
      await db.execute('''
        CREATE TABLE $_tableInsects (
          id TEXT PRIMARY KEY,
          name TEXT NOT NULL,
          scientific_name TEXT NOT NULL,
          description TEXT NOT NULL,
          image_path TEXT NOT NULL,
          identified_at TEXT NOT NULL,
          confidence REAL NOT NULL,
          characteristics TEXT NOT NULL,
          habitat TEXT NOT NULL,
          diet TEXT NOT NULL,
          size TEXT NOT NULL,
          is_dangerous INTEGER NOT NULL,
          family TEXT,
          genus TEXT,
          size_info TEXT,
          distribution TEXT,
          habitat_details TEXT,
          active_seasons TEXT,
          behavior TEXT,
          diet_details TEXT,
          impact_on_organisms TEXT,
          danger_level TEXT,
          danger_details TEXT,
          control_prevention TEXT,
          safety_advice TEXT,
          interesting_facts TEXT,
          conservation_status TEXT,
          ecological_importance TEXT,
          created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
          updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
        )
      ''');

      // Table des collections
      await db.execute('''
        CREATE TABLE $_tableCollections (
          id TEXT PRIMARY KEY,
          name TEXT NOT NULL,
          description TEXT NOT NULL,
          created_at TEXT NOT NULL,
          updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
        )
      ''');

      // Table de liaison collection-insectes
      await db.execute('''
        CREATE TABLE $_tableCollectionInsects (
          collection_id TEXT NOT NULL,
          insect_id TEXT NOT NULL,
          added_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
          PRIMARY KEY (collection_id, insect_id),
          FOREIGN KEY (collection_id) REFERENCES $_tableCollections (id) ON DELETE CASCADE,
          FOREIGN KEY (insect_id) REFERENCES $_tableInsects (id) ON DELETE CASCADE
        )
      ''');

      // Index pour améliorer les performances
      await db.execute(
        'CREATE INDEX idx_insects_identified_at ON $_tableInsects (identified_at DESC)',
      );
      await db.execute(
        'CREATE INDEX idx_insects_name ON $_tableInsects (name)',
      );
      await db.execute(
        'CREATE INDEX idx_collections_created_at ON $_tableCollections (created_at DESC)',
      );

      Logger.info('✅ Tables créées avec succès');
    } catch (e) {
      Logger.error('❌ Erreur lors de la création des tables: $e');
      rethrow;
    }
  }

  /// Gère les mises à jour de la base de données
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    Logger.info(
      '🔄 Mise à jour de la base de données de v$oldVersion vers v$newVersion',
    );
    // Ici, on ajouterait les migrations futures
  }

  /// Ferme la base de données
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
      Logger.info('🔒 Base de données fermée');
    }
  }

  // ========== OPÉRATIONS SUR LES INSECTES ==========

  /// Insère ou met à jour un insecte
  Future<void> insertOrUpdateInsect(InsectModel insect) async {
    try {
      final db = await database;

      final data = _insectToMap(insect);
      data['updated_at'] = DateTime.now().toIso8601String();

      await db.insert(
        _tableInsects,
        data,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      Logger.info('💾 Insecte sauvegardé: ${insect.name} (${insect.id})');
    } catch (e) {
      Logger.error('❌ Erreur lors de la sauvegarde de l\'insecte: $e');
      rethrow;
    }
  }

  /// Récupère tous les insectes de l'historique
  Future<List<InsectModel>> getAllInsects() async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> maps = await db.query(
        _tableInsects,
        orderBy: 'identified_at DESC',
      );

      return maps.map((map) => _mapToInsect(map)).toList();
    } catch (e) {
      Logger.error('❌ Erreur lors de la récupération des insectes: $e');
      return [];
    }
  }

  /// Récupère un insecte par son ID
  Future<InsectModel?> getInsectById(String id) async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> maps = await db.query(
        _tableInsects,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );

      if (maps.isNotEmpty) {
        return _mapToInsect(maps.first);
      }

      return null;
    } catch (e) {
      Logger.error('❌ Erreur lors de la récupération de l\'insecte: $e');
      return null;
    }
  }

  /// Supprime un insecte
  Future<void> deleteInsect(String id) async {
    try {
      final db = await database;

      await db.delete(_tableInsects, where: 'id = ?', whereArgs: [id]);

      Logger.info('🗑️ Insecte supprimé: $id');
    } catch (e) {
      Logger.error('❌ Erreur lors de la suppression de l\'insecte: $e');
      rethrow;
    }
  }

  /// Vide l'historique des insectes
  Future<void> clearAllInsects() async {
    try {
      final db = await database;

      await db.delete(_tableInsects);

      Logger.info('🗑️ Historique des insectes vidé');
    } catch (e) {
      Logger.error('❌ Erreur lors du vidage de l\'historique: $e');
      rethrow;
    }
  }

  /// Recherche des insectes par nom
  Future<List<InsectModel>> searchInsects(String query) async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> maps = await db.query(
        _tableInsects,
        where: 'name LIKE ? OR scientific_name LIKE ?',
        whereArgs: ['%$query%', '%$query%'],
        orderBy: 'identified_at DESC',
      );

      return maps.map((map) => _mapToInsect(map)).toList();
    } catch (e) {
      Logger.error('❌ Erreur lors de la recherche d\'insectes: $e');
      return [];
    }
  }

  /// Obtient tous les chemins d'images référencés
  Future<List<String>> getAllImagePaths() async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> maps = await db.query(
        _tableInsects,
        columns: ['image_path'],
      );

      return maps.map((map) => map['image_path'] as String).toList();
    } catch (e) {
      Logger.error(
        '❌ Erreur lors de la récupération des chemins d\'images: $e',
      );
      return [];
    }
  }

  // ========== OPÉRATIONS SUR LES COLLECTIONS ==========

  /// Récupère toutes les collections
  Future<List<CollectionModel>> getAllCollections() async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> maps = await db.query(
        _tableCollections,
        orderBy: 'created_at DESC',
      );

      List<CollectionModel> collections = [];

      for (final map in maps) {
        // Récupérer les IDs des insectes de cette collection
        final insectIds = await _getCollectionInsectIds(map['id']);

        collections.add(
          CollectionModel(
            id: map['id'],
            name: map['name'],
            description: map['description'],
            createdAt: DateTime.parse(map['created_at']),
            insectIds: insectIds,
          ),
        );
      }

      return collections;
    } catch (e) {
      Logger.error('❌ Erreur lors de la récupération des collections: $e');
      return [];
    }
  }

  /// Récupère les IDs des insectes d'une collection
  Future<List<String>> _getCollectionInsectIds(String collectionId) async {
    try {
      final db = await database;

      final List<Map<String, dynamic>> maps = await db.query(
        _tableCollectionInsects,
        columns: ['insect_id'],
        where: 'collection_id = ?',
        whereArgs: [collectionId],
        orderBy: 'added_at DESC',
      );

      return maps.map((map) => map['insect_id'] as String).toList();
    } catch (e) {
      Logger.error('❌ Erreur lors de la récupération des IDs d\'insectes: $e');
      return [];
    }
  }

  /// Sauvegarde une collection
  Future<void> saveCollection(CollectionModel collection) async {
    try {
      final db = await database;

      await db.insert(_tableCollections, {
        'id': collection.id,
        'name': collection.name,
        'description': collection.description,
        'created_at': collection.createdAt.toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);

      // Supprimer les anciennes associations
      await db.delete(
        _tableCollectionInsects,
        where: 'collection_id = ?',
        whereArgs: [collection.id],
      );

      // Ajouter les nouvelles associations
      for (final insectId in collection.insectIds) {
        await db.insert(_tableCollectionInsects, {
          'collection_id': collection.id,
          'insect_id': insectId,
          'added_at': DateTime.now().toIso8601String(),
        });
      }

      Logger.info('💾 Collection sauvegardée: ${collection.name}');
    } catch (e) {
      Logger.error('❌ Erreur lors de la sauvegarde de la collection: $e');
      rethrow;
    }
  }

  /// Supprime une collection
  Future<void> deleteCollection(String id) async {
    try {
      final db = await database;

      await db.delete(_tableCollections, where: 'id = ?', whereArgs: [id]);

      // Les associations sont supprimées automatiquement par CASCADE

      Logger.info('🗑️ Collection supprimée: $id');
    } catch (e) {
      Logger.error('❌ Erreur lors de la suppression de la collection: $e');
      rethrow;
    }
  }

  /// Ajoute un insecte à une collection
  Future<void> addInsectToCollection(
    String collectionId,
    String insectId,
  ) async {
    try {
      final db = await database;

      await db.insert(_tableCollectionInsects, {
        'collection_id': collectionId,
        'insect_id': insectId,
        'added_at': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.ignore);

      Logger.info(
        '➕ Insecte ajouté à la collection: $insectId -> $collectionId',
      );
    } catch (e) {
      Logger.error('❌ Erreur lors de l\'ajout à la collection: $e');
      rethrow;
    }
  }

  /// Supprime un insecte d'une collection
  Future<void> removeInsectFromCollection(
    String collectionId,
    String insectId,
  ) async {
    try {
      final db = await database;

      await db.delete(
        _tableCollectionInsects,
        where: 'collection_id = ? AND insect_id = ?',
        whereArgs: [collectionId, insectId],
      );

      Logger.info(
        '➖ Insecte retiré de la collection: $insectId <- $collectionId',
      );
    } catch (e) {
      Logger.error('❌ Erreur lors du retrait de la collection: $e');
      rethrow;
    }
  }

  // ========== MÉTHODES DE CONVERSION ==========

  /// Convertit un InsectModel en Map pour la base de données
  Map<String, dynamic> _insectToMap(InsectModel insect) {
    return {
      'id': insect.id,
      'name': insect.name,
      'scientific_name': insect.scientificName,
      'description': insect.description,
      'image_path': insect.imagePath,
      'identified_at': insect.identifiedAt.toIso8601String(),
      'confidence': insect.confidence,
      'characteristics': jsonEncode(insect.characteristics),
      'habitat': insect.habitat,
      'diet': insect.diet,
      'size': insect.size,
      'is_dangerous': insect.isDangerous ? 1 : 0,
      'family': insect.family,
      'genus': insect.genus,
      'size_info': insect.sizeInfo?.toJson() != null
          ? jsonEncode(insect.sizeInfo!.toJson())
          : null,
      'distribution': insect.distribution?.toJson() != null
          ? jsonEncode(insect.distribution!.toJson())
          : null,
      'habitat_details': insect.habitatDetails?.toJson() != null
          ? jsonEncode(insect.habitatDetails!.toJson())
          : null,
      'active_seasons': insect.activeSeasons?.toJson() != null
          ? jsonEncode(insect.activeSeasons!.toJson())
          : null,
      'behavior': insect.behavior?.toJson() != null
          ? jsonEncode(insect.behavior!.toJson())
          : null,
      'diet_details': insect.dietDetails?.toJson() != null
          ? jsonEncode(insect.dietDetails!.toJson())
          : null,
      'impact_on_organisms': insect.impactOnOrganisms?.toJson() != null
          ? jsonEncode(insect.impactOnOrganisms!.toJson())
          : null,
      'danger_level': insect.dangerLevel,
      'danger_details': insect.dangerDetails?.toJson() != null
          ? jsonEncode(insect.dangerDetails!.toJson())
          : null,
      'control_prevention': insect.controlPrevention?.toJson() != null
          ? jsonEncode(insect.controlPrevention!.toJson())
          : null,
      'safety_advice': insect.safetyAdvice?.toJson() != null
          ? jsonEncode(insect.safetyAdvice!.toJson())
          : null,
      'interesting_facts': insect.interestingFacts != null
          ? jsonEncode(insect.interestingFacts!)
          : null,
      'conservation_status': insect.conservationStatus,
      'ecological_importance': insect.ecologicalImportance,
      'created_at': DateTime.now().toIso8601String(),
    };
  }

  /// Convertit une Map de la base de données en InsectModel
  InsectModel _mapToInsect(Map<String, dynamic> map) {
    return InsectModel(
      id: map['id'],
      name: map['name'],
      scientificName: map['scientific_name'],
      description: map['description'],
      imagePath: map['image_path'],
      identifiedAt: DateTime.parse(map['identified_at']),
      confidence: map['confidence'],
      characteristics: List<String>.from(jsonDecode(map['characteristics'])),
      habitat: map['habitat'],
      diet: map['diet'],
      size: map['size'],
      isDangerous: map['is_dangerous'] == 1,
      family: map['family'],
      genus: map['genus'],
      sizeInfo: map['size_info'] != null
          ? SizeInfo.fromJson(jsonDecode(map['size_info']))
          : null,
      distribution: map['distribution'] != null
          ? Distribution.fromJson(jsonDecode(map['distribution']))
          : null,
      habitatDetails: map['habitat_details'] != null
          ? Habitat.fromJson(jsonDecode(map['habitat_details']))
          : null,
      activeSeasons: map['active_seasons'] != null
          ? ActiveSeasons.fromJson(jsonDecode(map['active_seasons']))
          : null,
      behavior: map['behavior'] != null
          ? Behavior.fromJson(jsonDecode(map['behavior']))
          : null,
      dietDetails: map['diet_details'] != null
          ? Diet.fromJson(jsonDecode(map['diet_details']))
          : null,
      impactOnOrganisms: map['impact_on_organisms'] != null
          ? ImpactOnOrganisms.fromJson(jsonDecode(map['impact_on_organisms']))
          : null,
      dangerLevel: map['danger_level'],
      dangerDetails: map['danger_details'] != null
          ? DangerDetails.fromJson(jsonDecode(map['danger_details']))
          : null,
      controlPrevention: map['control_prevention'] != null
          ? ControlPrevention.fromJson(jsonDecode(map['control_prevention']))
          : null,
      safetyAdvice: map['safety_advice'] != null
          ? SafetyAdvice.fromJson(jsonDecode(map['safety_advice']))
          : null,
      interestingFacts: map['interesting_facts'] != null
          ? List<String>.from(jsonDecode(map['interesting_facts']))
          : null,
      conservationStatus: map['conservation_status'],
      ecologicalImportance: map['ecological_importance'],
    );
  }
}
