import 'package:dr_plant/features/home/data/model/disease_image_model.dart';

class DiseaseModel {
  final int id;
  final String commonName;
  final String scientificName;
  final List<String> otherNames;
  final String? family;
  final String? description;
  final String? solution;
  final List<String> hosts;
  final List<DiseaseImageModel> images;

  const DiseaseModel({
    required this.id,
    required this.commonName,
    required this.scientificName,
    required this.otherNames,
    required this.family,
    required this.description,
    required this.solution,
    required this.hosts,
    required this.images,
  });

  factory DiseaseModel.fromJson(Map<String, dynamic> json) {
    return DiseaseModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse('${json['id']}') ?? 0,
      commonName: json['common_name']?.toString() ?? '',
      scientificName: json['scientific_name']?.toString().trim() ?? '',
      otherNames: (json['other_name'] as List? ?? [])
          .map((item) => item.toString())
          .toList(),
      family: json['family']?.toString(),
      description: json['description']?.toString(),
      solution: json['solution']?.toString(),
      hosts: (json['host'] as List? ?? [])
          .map((item) => item.toString())
          .toList(),
     images: (json['images'] as List? ?? [])
    .whereType<Map>()
    .map(
      (item) => DiseaseImageModel.fromJson(
        Map<String, dynamic>.from(item),
      ),
    )
    .toList(),
    );
  }

  String? get imageUrl {
    if (images.isEmpty) return null;

    final image = images.first;

    return image.regularUrl ??
        image.mediumUrl ??
        image.smallUrl ??
        image.thumbnail ??
        image.originalUrl;
  }
}
