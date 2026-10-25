class DiseaseImageModel {
  final String? originalUrl;
  final String? regularUrl;
  final String? mediumUrl;
  final String? smallUrl;
  final String? thumbnail;

  const DiseaseImageModel({
    this.originalUrl,
    this.regularUrl,
    this.mediumUrl,
    this.smallUrl,
    this.thumbnail,
  });

  factory DiseaseImageModel.fromJson(Map<String, dynamic> json) {
    return DiseaseImageModel(
      originalUrl: json['original_url']?.toString(),
      regularUrl: json['regular_url']?.toString(),
      mediumUrl: json['medium_url']?.toString(),
      smallUrl: json['small_url']?.toString(),
      thumbnail: json['thumbnail']?.toString(),
    );
  }
}
