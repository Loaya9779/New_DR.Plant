
class DiseaseModel {
  final int id;
  final String name;
  final String scientificName;
  final String? description;
  final String? solution;
  final String? imageUrl;

  const DiseaseModel({
    required this.id,
    required this.name,
    required this.scientificName,
    this.description,
    this.solution,
    this.imageUrl,
  });

  factory DiseaseModel.fromJson(Map<String, dynamic> json) {
    final images = json['images'];
    String? imageUrl;

    if (images is List && images.isNotEmpty) {
      final image = images.first;

      if (image is Map) {
        imageUrl = image['regular_url'] as String? ??
            image['medium_url'] as String? ??
            image['small_url'] as String?;
      }
    }

    return DiseaseModel(
      id: json['id'] as int? ?? 0,
      name: json['common_name'] as String? ?? 'Unknown Disease',
      scientificName: json['scientific_name'] as String? ??
          'Scientific name unavailable',
      description: _parseText(json['description']),
      solution: _parseText(json['solution']),
      imageUrl: imageUrl,
    );
  }

  static String? _parseText(dynamic value) {
    if (value is String) {
      return value;
    }

    if (value is List) {
      return value
          .whereType<Map>()
          .map((item) => item['description']?.toString() ?? '')
          .where((text) => text.isNotEmpty)
          .join('\n\n');
    }

    return null;
  }
}
