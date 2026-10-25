
import 'package:dio/dio.dart';
import 'package:dr_plant/features/diseases/data/model/disease_page_model.dart';
import 'package:dr_plant/features/diseases/data/services/disease_dio.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';

class DiseaseDataSource {
  final Dio dio;

  DiseaseDataSource({Dio? dio}) : dio = dio ?? Dio();

  Future<DiseasePageModel> getDiseases({
    int page = 1,
    String? query,
  }) async {
    final response = await dio.get(
      '${DiseaseDio.perenualBaseUrl}'
      '${DiseaseDio.diseasesEndpoint}',
      queryParameters: {
        'key': DiseaseDio.perenualApiKey,
        'page': page,
        if (query != null && query.trim().isNotEmpty)
          'q': query.trim(),
      },
    );

    final responseData = response.data;

    if (responseData is! Map<String, dynamic>) {
      throw Exception('Invalid diseases API response');
    }

    final rawData = responseData['data'];

    final diseases = rawData is List
        ? rawData
            .whereType<Map<String, dynamic>>()
            .map(DiseaseModel.fromJson)
            .toList()
        : <DiseaseModel>[];

    return DiseasePageModel(
      diseases: diseases,
      currentPage: _toInt(responseData['current_page'], page),
      lastPage: _toInt(responseData['last_page'], page),
      total: _toInt(responseData['total'], diseases.length),
    );
  }

  int _toInt(dynamic value, int fallback) {
    if (value is int) return value;
    return int.tryParse('$value') ?? fallback;
  }
}
