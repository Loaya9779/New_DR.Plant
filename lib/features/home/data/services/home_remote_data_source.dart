
import 'package:dr_plant/core/services/home_cache_service.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:dr_plant/features/home/data/services/dio_client.dart';
import 'package:flutter/foundation.dart';

class HomeRemoteDataSource {
  final DioClient client;
  final HomeCacheService cacheService = HomeCacheService();

  HomeRemoteDataSource(this.client);

  List<dynamic>? _cachedPlants;

  final Map<String, Map<String, dynamic>> _cachedPlantDetails = {};

  Future<List<PlantModel>> getPlants({
    int page = 1,
    String? query,
  }) async {
    try {
      if (_cachedPlants == null) {
        final response = await client.get('/plants/index.json');

        if (response.data is! List) {
          throw const FormatException(
            'Invalid PlantSolve plants index response',
          );
        }

        _cachedPlants = response.data as List<dynamic>;

        debugPrint('PLANTS COUNT: ${_cachedPlants!.length}');
      }

      var data = List<dynamic>.from(_cachedPlants!);

      if (query != null && query.trim().isNotEmpty) {
        final search = query.trim().toLowerCase();

        data = data.where((plant) {
          final item = Map<String, dynamic>.from(plant);

          final slug = (item['slug'] ?? '').toString();
          final scientificName =
              (item['scientificName'] ??
                      item['scientific_name'] ??
                      '')
                  .toString();
          final commonName =
              (item['commonName'] ?? item['name'] ?? '').toString();

          return slug.toLowerCase().contains(search) ||
              scientificName.toLowerCase().contains(search) ||
              commonName.toLowerCase().contains(search);
        }).toList();
      }

      const pageSize = 20;
      final start = (page - 1) * pageSize;

      if (start >= data.length || start < 0) {
        return [];
      }

      final end = (start + pageSize).clamp(0, data.length);
      final pageData = data.sublist(start, end);

      return await Future.wait(
        pageData.map((plant) async {
          final item = Map<String, dynamic>.from(plant);
          final slug = (item['slug'] ?? '').toString();

          if (slug.isEmpty) {
            return PlantModel.fromJson(item);
          }

          Map<String, dynamic>? details;

          try {
            details = _cachedPlantDetails[slug] ??
                cacheService.getPlantDetails(slug);

            if (details == null) {
              final response = await client.get('/plants/$slug.json');

              if (response.data is! Map) {
                throw const FormatException(
                  'Invalid plant details response',
                );
              }

              details = Map<String, dynamic>.from(
                response.data as Map,
              );

              await cacheService.savePlantDetails(slug, details);
            }

            _cachedPlantDetails[slug] = details;
          } catch (error) {
            debugPrint('Plant details failed for $slug: $error');

            details = _cachedPlantDetails[slug] ??
                cacheService.getPlantDetails(slug);
          }

          final combinedData = <String, dynamic>{
            ...item,
            if (details != null) ...details,
            'id': item['id'] ?? details?['id'],
            'slug': slug,
          };

          return PlantModel.fromJson(combinedData);
        }),
      );
    } catch (error) {
      debugPrint('PlantSolve error: $error');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getPlantDetails(String slug) async {
    final cachedDetails = _cachedPlantDetails[slug] ??
        cacheService.getPlantDetails(slug);

    if (cachedDetails != null) {
      _cachedPlantDetails[slug] = cachedDetails;
      return cachedDetails;
    }

    final response = await client.get('/plants/$slug.json');

    if (response.data is! Map) {
      throw const FormatException(
        'Invalid plant details response',
      );
    }

    final details = Map<String, dynamic>.from(
      response.data as Map,
    );

    await cacheService.savePlantDetails(slug, details);
    _cachedPlantDetails[slug] = details;

    return details;
  }

  Future<List<DiseaseModel>> getDiseases({
    int page = 1,
    String? query,
  }) async {
    throw UnsupportedError(
      'Disease endpoint has not been implemented.',
    );
  }
}
