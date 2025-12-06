import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';

/// Test simple des permissions caméra et galerie
void main() {
  runApp(const PermissionTestApp());
}

class PermissionTestApp extends StatelessWidget {
  const PermissionTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Test Permissions',
      home: const PermissionTestScreen(),
    );
  }
}

class PermissionTestScreen extends StatefulWidget {
  const PermissionTestScreen({super.key});

  @override
  State<PermissionTestScreen> createState() => _PermissionTestScreenState();
}

class _PermissionTestScreenState extends State<PermissionTestScreen> {
  final ImagePicker _picker = ImagePicker();
  String _status = 'Prêt à tester les permissions';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Permissions'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  _status,
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            ElevatedButton.icon(
              onPressed: _checkCameraPermission,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Vérifier Permission Caméra'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 12),
            
            ElevatedButton.icon(
              onPressed: _checkPhotosPermission,
              icon: const Icon(Icons.photo_library),
              label: const Text('Vérifier Permission Photos'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            
            ElevatedButton.icon(
              onPressed: _testCamera,
              icon: const Icon(Icons.camera),
              label: const Text('Tester Caméra'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 12),
            
            ElevatedButton.icon(
              onPressed: _testGallery,
              icon: const Icon(Icons.photo),
              label: const Text('Tester Galerie'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkCameraPermission() async {
    final status = await Permission.camera.status;
    setState(() {
      _status = 'Permission Caméra: ${_getStatusText(status)}';
    });
  }

  Future<void> _checkPhotosPermission() async {
    final status = await Permission.photos.status;
    setState(() {
      _status = 'Permission Photos: ${_getStatusText(status)}';
    });
  }

  Future<void> _testCamera() async {
    try {
      setState(() {
        _status = 'Ouverture de la caméra...';
      });
      
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      
      if (photo != null) {
        setState(() {
          _status = '✅ Photo prise avec succès!\nChemin: ${photo.path}';
        });
      } else {
        setState(() {
          _status = '❌ Aucune photo prise';
        });
      }
    } catch (e) {
      setState(() {
        _status = '❌ Erreur caméra: $e';
      });
    }
  }

  Future<void> _testGallery() async {
    try {
      setState(() {
        _status = 'Ouverture de la galerie...';
      });
      
      final XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
      
      if (photo != null) {
        setState(() {
          _status = '✅ Photo sélectionnée avec succès!\nChemin: ${photo.path}';
        });
      } else {
        setState(() {
          _status = '❌ Aucune photo sélectionnée';
        });
      }
    } catch (e) {
      setState(() {
        _status = '❌ Erreur galerie: $e';
      });
    }
  }

  String _getStatusText(PermissionStatus status) {
    switch (status) {
      case PermissionStatus.granted:
        return '✅ Accordée';
      case PermissionStatus.denied:
        return '❌ Refusée';
      case PermissionStatus.restricted:
        return '⚠️ Restreinte';
      case PermissionStatus.limited:
        return '⚠️ Limitée';
      case PermissionStatus.permanentlyDenied:
        return '🚫 Refusée définitivement';
      default:
        return '❓ Inconnue';
    }
  }
}
