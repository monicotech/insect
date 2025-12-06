import 'dart:io';
import 'dart:typed_data';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import '../../core/utils/logger.dart';

/// Service pour la gestion persistante des images
/// Responsabilité : Sauvegarder et récupérer les images dans le stockage local
class ImageStorageService {
  static const String _imagesFolder = 'insect_images';
  
  /// Répertoire de stockage des images
  Directory? _imagesDirectory;
  
  /// Initialise le service
  Future<void> init() async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      _imagesDirectory = Directory(path.join(appDir.path, _imagesFolder));
      
      // Créer le répertoire s'il n'existe pas
      if (!await _imagesDirectory!.exists()) {
        await _imagesDirectory!.create(recursive: true);
        Logger.info('📁 Répertoire d\'images créé: ${_imagesDirectory!.path}');
      }
      
      Logger.info('✅ ImageStorageService initialisé: ${_imagesDirectory!.path}');
    } catch (e) {
      Logger.error('❌ Erreur lors de l\'initialisation d\'ImageStorageService: $e');
      rethrow;
    }
  }
  
  /// Sauvegarde une image et retourne le chemin persistant
  /// [sourcePath] : Chemin de l'image source (temporaire)
  /// [insectId] : ID unique de l'insecte pour nommer le fichier
  Future<String?> saveImage(String sourcePath, String insectId) async {
    try {
      if (_imagesDirectory == null) {
        await init();
      }
      
      final sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) {
        Logger.error('❌ Fichier source inexistant: $sourcePath');
        return null;
      }
      
      // Générer un nom de fichier unique
      final extension = path.extension(sourcePath).toLowerCase();
      final fileName = '${insectId}_${DateTime.now().millisecondsSinceEpoch}$extension';
      final destinationPath = path.join(_imagesDirectory!.path, fileName);
      
      // Copier le fichier
      final destinationFile = await sourceFile.copy(destinationPath);
      
      Logger.info('💾 Image sauvegardée: $destinationPath');
      return destinationFile.path;
      
    } catch (e) {
      Logger.error('❌ Erreur lors de la sauvegarde de l\'image: $e');
      return null;
    }
  }
  
  /// Sauvegarde une image à partir de bytes
  /// [imageBytes] : Données de l'image
  /// [insectId] : ID unique de l'insecte
  /// [extension] : Extension du fichier (ex: '.jpg', '.png')
  Future<String?> saveImageFromBytes(
    Uint8List imageBytes, 
    String insectId, 
    String extension,
  ) async {
    try {
      if (_imagesDirectory == null) {
        await init();
      }
      
      // Générer un nom de fichier unique
      final fileName = '${insectId}_${DateTime.now().millisecondsSinceEpoch}$extension';
      final destinationPath = path.join(_imagesDirectory!.path, fileName);
      
      // Écrire les bytes dans le fichier
      final file = File(destinationPath);
      await file.writeAsBytes(imageBytes);
      
      Logger.info('💾 Image sauvegardée depuis bytes: $destinationPath');
      return destinationPath;
      
    } catch (e) {
      Logger.error('❌ Erreur lors de la sauvegarde de l\'image depuis bytes: $e');
      return null;
    }
  }
  
  /// Vérifie si une image existe
  /// [imagePath] : Chemin de l'image à vérifier
  Future<bool> imageExists(String imagePath) async {
    try {
      final file = File(imagePath);
      return await file.exists();
    } catch (e) {
      Logger.error('❌ Erreur lors de la vérification de l\'image: $e');
      return false;
    }
  }
  
  /// Supprime une image
  /// [imagePath] : Chemin de l'image à supprimer
  Future<bool> deleteImage(String imagePath) async {
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
        Logger.info('🗑️ Image supprimée: $imagePath');
        return true;
      }
      return false;
    } catch (e) {
      Logger.error('❌ Erreur lors de la suppression de l\'image: $e');
      return false;
    }
  }
  
  /// Nettoie les images orphelines (non référencées en base)
  /// [referencedPaths] : Liste des chemins d'images référencés en base
  Future<int> cleanupOrphanedImages(List<String> referencedPaths) async {
    try {
      if (_imagesDirectory == null) {
        await init();
      }
      
      int deletedCount = 0;
      final files = await _imagesDirectory!.list().toList();
      
      for (final entity in files) {
        if (entity is File) {
          final filePath = entity.path;
          
          // Si le fichier n'est pas référencé, le supprimer
          if (!referencedPaths.contains(filePath)) {
            await entity.delete();
            deletedCount++;
            Logger.info('🗑️ Image orpheline supprimée: $filePath');
          }
        }
      }
      
      Logger.info('🧹 Nettoyage terminé: $deletedCount images supprimées');
      return deletedCount;
      
    } catch (e) {
      Logger.error('❌ Erreur lors du nettoyage des images: $e');
      return 0;
    }
  }
  
  /// Obtient la taille totale des images stockées
  Future<int> getTotalStorageSize() async {
    try {
      if (_imagesDirectory == null) {
        await init();
      }
      
      int totalSize = 0;
      final files = await _imagesDirectory!.list().toList();
      
      for (final entity in files) {
        if (entity is File) {
          final stat = await entity.stat();
          totalSize += stat.size;
        }
      }
      
      return totalSize;
      
    } catch (e) {
      Logger.error('❌ Erreur lors du calcul de la taille de stockage: $e');
      return 0;
    }
  }
  
  /// Formate la taille en bytes en format lisible
  String formatStorageSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}
