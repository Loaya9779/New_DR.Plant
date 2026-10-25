import 'package:cached_network_image/cached_network_image.dart';
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class DiseaseCard extends StatelessWidget {
  final String name;
  final String scientificName;
  final String? imageUrl;
  final String severity;
  final String actionText;
  final VoidCallback? onTap;

  const DiseaseCard({
    super.key,
    required this.name,
    required this.scientificName,
    required this.imageUrl,
    required this.severity,
    required this.actionText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (imageUrl != null && imageUrl!.isNotEmpty)
                  CachedNetworkImage(
                    imageUrl: imageUrl!,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (_, __, ___) => const Center(
                      child: Icon(Icons.image_not_supported_outlined, size: 48),
                    ),
                  )
                else
                  _buildPlaceholder(),
                Positioned(
                  top: AppDimensions.spaceXS,
                  right: AppDimensions.spaceXS,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.spaceXS,
                      vertical: AppDimensions.spaceXXS,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusCircular,
                      ),
                    ),
                    child: Text(
                      severity,
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spaceXS),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.label,
                  ),
                  const SizedBox(height: AppDimensions.spaceXXS),
                  Text(
                    scientificName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall.copyWith(fontSize: 10),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 28,
                    child: TextButton(
                      onPressed: onTap,
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.surface,
                        foregroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.spaceXS,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              actionText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.label.copyWith(fontSize: 10),
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward,
                            size: AppDimensions.iconSM,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppColors.surface,
      child: const Center(
        child: Icon(
          Icons.eco,
          color: AppColors.primary,
          size: AppDimensions.iconLG,
        ),
      ),
    );
  }
}
