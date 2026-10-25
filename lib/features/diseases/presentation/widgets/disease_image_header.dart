
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class DiseaseImageHeader extends StatelessWidget {
  final String? imageUrl;

  const DiseaseImageHeader({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        background: imageUrl != null && imageUrl!.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: imageUrl!,
                fit: BoxFit.cover,
                placeholder: (_, __) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (_, __, ___) => const Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 48,
                  ),
                ),
              )
            : const Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  size: 48,
                ),
              ),
      ),
    );
  }
}
