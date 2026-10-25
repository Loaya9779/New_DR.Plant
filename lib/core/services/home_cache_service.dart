import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeCacheService {
  static const String boxName = 'drPlantCache';

  Box get _box => Hive.box(boxName);

  Future<void> savePlants(String key, List<PlantModel> plants) async {
    final data = plants.map((plant) {
      return {
        'id': plant.id,
        'name': plant.name,
        'scientificName': plant.scientificName,
        'category': plant.category,
        'imageUrl': plant.imageUrl,
        'slug': plant.slug,
      };
    }).toList();

    await _box.put('plants_$key', data);
  }

  List<PlantModel> getPlants(String key) {
    final cachedData = _box.get('plants_$key');

    if (cachedData is! List) {
      return [];
    }

    return cachedData
        .whereType<Map>()
        .map(
          (item) => PlantModel.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  Future<void> savePlantDetails(
    String plantKey,
    Map<String, dynamic> details,
  ) async {
    await _box.put('plant_details_$plantKey', details);
  }

  Map<String, dynamic>? getPlantDetails(String plantKey) {
    final cachedData = _box.get('plant_details_$plantKey');

    if (cachedData is Map) {
      return Map<String, dynamic>.from(cachedData);
    }

    return null;
  }

  Future<void> clearPlants(String key) async {
    await _box.delete('plants_$key');
  }

  Future<void> clearPlantDetails(String plantKey) async {
    await _box.delete('plant_details_$plantKey');
  }
}
