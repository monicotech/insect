import 'package:get_storage/get_storage.dart';
import '../models/insect_model.dart';

class InsectService {
  static const String _storageKey = 'identified_insects';
  final GetStorage _storage = GetStorage();

  Future<List<InsectModel>> getIdentifiedInsects() async {
    final List<dynamic> data = _storage.read(_storageKey) ?? [];
    return data.map((json) => InsectModel.fromJson(json)).toList();
  }

  Future<void> saveIdentifiedInsect(InsectModel insect) async {
    final List<InsectModel> insects = await getIdentifiedInsects();
    insects.add(insect);
    final List<Map<String, dynamic>> jsonData = 
        insects.map((insect) => insect.toJson()).toList();
    await _storage.write(_storageKey, jsonData);
  }

  Future<void> deleteIdentifiedInsect(String id) async {
    final List<InsectModel> insects = await getIdentifiedInsects();
    insects.removeWhere((insect) => insect.id == id);
    final List<Map<String, dynamic>> jsonData = 
        insects.map((insect) => insect.toJson()).toList();
    await _storage.write(_storageKey, jsonData);
  }

  Future<void> clearAllInsects() async {
    await _storage.remove(_storageKey);
  }
}
