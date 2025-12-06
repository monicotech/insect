import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/utils/logger.dart';

/// Service dédié à la sélection d'images
/// Responsabilité unique : gestion de la sélection d'images depuis la galerie
class ImagePickerService extends GetxService {
  final ImagePicker _picker = ImagePicker();

  // Configuration par défaut
  static const int _defaultImageQuality = 80;
  static const double _defaultMaxWidth = 1920;
  static const double _defaultMaxHeight = 1080;

  /// Sélectionne une image depuis la galerie
  Future<String?> pickImageFromGallery({
    int imageQuality = _defaultImageQuality,
    double? maxWidth = _defaultMaxWidth,
    double? maxHeight = _defaultMaxHeight,
  }) async {
    try {
      Logger.info('Picking image from gallery...');

      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: imageQuality,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
      );

      if (image != null) {
        Logger.info('Image selected from gallery: ${image.path}');
        return image.path;
      } else {
        Logger.info('No image selected from gallery');
        return null;
      }
    } catch (e) {
      Logger.error('Error picking image from gallery: $e');
      return null;
    }
  }

  /// Sélectionne une image depuis la caméra
  Future<String?> pickImageFromCamera({
    int imageQuality = _defaultImageQuality,
    double? maxWidth = _defaultMaxWidth,
    double? maxHeight = _defaultMaxHeight,
  }) async {
    try {
      Logger.info('Taking picture with camera...');

      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: imageQuality,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
      );

      if (image != null) {
        Logger.info('Picture taken with camera: ${image.path}');
        return image.path;
      } else {
        Logger.info('No picture taken');
        return null;
      }
    } catch (e) {
      Logger.error('Error taking picture with camera: $e');
      return null;
    }
  }

  /// Sélectionne plusieurs images depuis la galerie
  Future<List<String>> pickMultipleImages({
    int imageQuality = _defaultImageQuality,
    double? maxWidth = _defaultMaxWidth,
    double? maxHeight = _defaultMaxHeight,
    int? limit,
  }) async {
    try {
      Logger.info('Picking multiple images from gallery...');

      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: imageQuality,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        limit: limit,
      );

      final List<String> imagePaths = images
          .map((image) => image.path)
          .toList();
      Logger.info('${imagePaths.length} images selected from gallery');

      return imagePaths;
    } catch (e) {
      Logger.error('Error picking multiple images from gallery: $e');
      return [];
    }
  }

  /// Affiche un dialogue de sélection de source d'image
  Future<String?> showImageSourceDialog() async {
    try {
      final result = await Get.dialog<ImageSource>(
        AlertDialog(
          title: const Text('Sélectionner une source'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Caméra'),
                onTap: () => Get.back(result: ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Galerie'),
                onTap: () => Get.back(result: ImageSource.gallery),
              ),
            ],
          ),
        ),
      );

      if (result != null) {
        switch (result) {
          case ImageSource.camera:
            return await pickImageFromCamera();
          case ImageSource.gallery:
            return await pickImageFromGallery();
        }
      }

      return null;
    } catch (e) {
      Logger.error('Error showing image source dialog: $e');
      return null;
    }
  }

  /// Valide qu'un fichier image existe et est accessible
  Future<bool> validateImageFile(String imagePath) async {
    try {
      final file = XFile(imagePath);
      final length = await file.length();

      if (length == 0) {
        Logger.warning('Image file is empty: $imagePath');
        return false;
      }

      Logger.info('Image file validated: $imagePath ($length bytes)');
      return true;
    } catch (e) {
      Logger.error('Error validating image file: $e');
      return false;
    }
  }

  /// Obtient les informations d'un fichier image
  Future<Map<String, dynamic>?> getImageInfo(String imagePath) async {
    try {
      final file = XFile(imagePath);
      final length = await file.length();
      final lastModified = await file.lastModified();

      return {
        'path': imagePath,
        'name': file.name,
        'size': length,
        'lastModified': lastModified,
      };
    } catch (e) {
      Logger.error('Error getting image info: $e');
      return null;
    }
  }

  /// Obtient la taille recommandée pour l'optimisation d'image
  Map<String, double> getRecommendedImageSize() {
    return {'maxWidth': _defaultMaxWidth, 'maxHeight': _defaultMaxHeight};
  }

  /// Obtient la qualité recommandée pour l'optimisation d'image
  int getRecommendedImageQuality() {
    return _defaultImageQuality;
  }
}
