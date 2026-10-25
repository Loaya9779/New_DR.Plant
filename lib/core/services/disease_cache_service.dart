
import 'package:dr_plant/features/diseases/data/model/disease_page_model.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class DiseaseCacheService {
  static const String boxName = 'drPlantCache';

  Box get _box => Hive.box(boxName);

  Future<void> saveDiseases(
    String key,
    DiseasePageModel page,
  ) async {
    final data = {
      'diseases': page.diseases.map((disease) {
        return {
          'id': disease.id,
          'common_name': disease.commonName,
          'scientific_name': disease.scientificName,
          'other_name': disease.otherNames,
          'family': disease.family,
          'description': disease.description,
          'solution': disease.solution,
          'host': disease.hosts,
          'images': disease.images.map((image) {
            return {
              'original_url': image.originalUrl,
              'regular_url': image.regularUrl,
              'medium_url': image.mediumUrl,
              'small_url': image.smallUrl,
              'thumbnail': image.thumbnail,
            };
          }).toList(),
        };
      }).toList(),
      'currentPage': page.currentPage,
      'lastPage': page.lastPage,
      'total': page.total,
    };

    await _box.put('diseases_$key', data);
  }

  DiseasePageModel? getDiseases(String key) {
    final cachedData = _box.get('diseases_$key');

    if (cachedData is! Map) {
      return null;
    }

    final data = Map<String, dynamic>.from(cachedData);
    final rawDiseases = data['diseases'];

    final diseases = rawDiseases is List
        ? rawDiseases.whereType<Map>().map((item) {
            return DiseaseModel.fromJson(
              Map<String, dynamic>.from(item),
            );
          }).toList()
        : <DiseaseModel>[];

    return DiseasePageModel(
      diseases: diseases,
      currentPage: _toInt(data['currentPage'], 1),
      lastPage: _toInt(data['lastPage'], 1),
      total: _toInt(data['total'], diseases.length),
    );
  }

  Future<void> clearDiseases(String key) async {
    await _box.delete('diseases_$key');
  }

  int _toInt(dynamic value, int fallback) {
    if (value is int) return value;
    return int.tryParse('$value') ?? fallback;
  }
}
