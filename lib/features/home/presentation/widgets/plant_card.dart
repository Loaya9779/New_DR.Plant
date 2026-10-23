import 'package:cached_network_image/cached_network_image.dart';
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class PlantCard extends StatelessWidget {
  final String name;
  final String category;
  final String? imagePath;
  final VoidCallback? onTap;

  const PlantCard({
    super.key,
    required this.name,
    required this.category,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = imagePath?.trim() ?? '';

    final validUri = Uri.tryParse(imageUrl);
    final hasValidImage =
        imageUrl.isNotEmpty &&
        imageUrl.toLowerCase() != 'null' &&
        validUri != null &&
        validUri.hasScheme &&
        (validUri.scheme == 'https' || validUri.scheme == 'http') &&
        validUri.host.isNotEmpty;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceXS),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
                  child: SizedBox(
                    width: double.infinity,
                    child: hasValidImage
                        ? CachedNetworkImage(
                            imageUrl: validUri.toString(),
                            fit: BoxFit.cover,
                            width: double.infinity,
                            placeholder: (context, url) =>
                                _buildImagePlaceholder(),
                            errorWidget: (context, url, error) {
                              debugPrint('Plant image failed: $url');
                              debugPrint('Image error: $error');
                              return _buildImagePlaceholder();
                            },
                          )
                        : _buildImagePlaceholder(),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.spaceXS),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.label,
              ),
              const SizedBox(height: AppDimensions.spaceXXS),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.spaceXS,
                        vertical: AppDimensions.spaceXXS,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusCircular,
                        ),
                      ),
                      child: Text(
                        category,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.label.copyWith(
                          fontSize: 10,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spaceXS),
                  const Icon(
                    Icons.eco_outlined,
                    color: AppColors.primary,
                    size: AppDimensions.iconSM,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      alignment: Alignment.center,
      child: const Icon(
        Icons.eco,
        color: AppColors.primary,
        size: AppDimensions.iconLG,
      ),
    );
  }
}
