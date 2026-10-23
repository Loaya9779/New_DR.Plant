
class PlantModel {
  final int id;
  final String name;
  final String scientificName;
  final String category;
  final String? imageUrl;
  final String slug;

  const PlantModel({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.category,
    this.imageUrl,
    this.slug = '',
  });

  factory PlantModel.fromJson(Map<String, dynamic> json) {
    final taxonomy = json['taxonomy'];
    final media = json['media'];

    return PlantModel(
      id: _resolveId(json),
      name: _resolveName(json),
      scientificName: _resolveScientificName(json, taxonomy),
      category: _resolveCategory(json),
      imageUrl: _resolveImageUrl(json, media),
      slug: (json['slug'] ?? '').toString(),
    );
  }

  static int _resolveId(Map<String, dynamic> json) {
    final value = json['id'];

    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;

    return 0;
  }

  static String _resolveName(Map<String, dynamic> json) {
    final value = json['commonName'] ??
        json['common_name'] ??
        json['name'] ??
        json['title'] ??
        json['slug'] ??
        json['scientificName'] ??
        json['scientific_name'];

    if (value == null || value.toString().trim().isEmpty) {
      return 'Unknown Plant';
    }

    return value.toString().replaceAll('-', ' ');
  }

  static String _resolveScientificName(
    Map<String, dynamic> json,
    dynamic taxonomy,
  ) {
    final value = json['scientificName'] ??
        json['scientific_name'] ??
        (taxonomy is Map ? taxonomy['sciName'] : null);

    if (value == null || value.toString().trim().isEmpty) {
      return 'Unknown';
    }

    return value.toString();
  }

  static String _resolveCategory(Map<String, dynamic> json) {
    final value = json['category'] ??
        json['type'] ??
        json['difficulty'] ??
        'Plant';

    return value.toString();
  }

  static String? _resolveImageUrl(
    Map<String, dynamic> json,
    dynamic media,
  ) {
    final value = json['featuredImage'] ??
        json['heroImage'] ??
        (media is Map ? media['primary'] : null) ??
        json['imageUrl'] ??
        json['image_url'] ??
        json['thumbnail'];

    if (value == null || value.toString().trim().isEmpty) {
      return null;
    }

    final image = value.toString().trim();

    if (image == 'null') return null;

    final uri = Uri.tryParse(image);

    if (uri != null && uri.hasScheme && uri.host.isNotEmpty) {
      if (uri.scheme == 'http' || uri.scheme == 'https') {
        return image;
      }

      return null;
    }

    if (image.startsWith('/')) {
      return 'https://www.plantsolve.com$image';
    }

    return 'https://www.plantsolve.com/$image';
  }
}
