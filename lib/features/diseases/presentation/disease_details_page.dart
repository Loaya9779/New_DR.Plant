
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/utils/disease_text_formatter.dart';
import 'package:dr_plant/features/diseases/presentation/widgets/disease_detail_section.dart';
import 'package:dr_plant/features/diseases/presentation/widgets/disease_image_header.dart';
import 'package:dr_plant/features/diseases/presentation/widgets/disease_info_header.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:flutter/material.dart';

class DiseaseDetailsPage extends StatelessWidget {
  final DiseaseModel disease;

  const DiseaseDetailsPage({
    super.key,
    required this.disease,
  });

  bool _hasText(String? value) =>
      value != null && value.trim().isNotEmpty;

  bool get _hasDetails =>
      disease.hosts.isNotEmpty ||
      _hasText(disease.family) ||
      _hasText(disease.description) ||
      _hasText(disease.solution) ||
      disease.otherNames.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          DiseaseImageHeader(imageUrl: disease.imageUrl),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spaceMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DiseaseInfoHeader(disease: disease),
                  const SizedBox(height: 24),
                  if (disease.hosts.isNotEmpty)
                    DiseaseDetailSection(
                      title: 'Affected Plants',
                      icon: Icons.eco_outlined,
                      content: disease.hosts.join(', '),
                    ),
                  if (_hasText(disease.family))
                    DiseaseDetailSection(
                      title: 'Plant Family',
                      icon: Icons.category_outlined,
                      content: disease.family!.trim(),
                    ),
                  if (_hasText(disease.description))
                    DiseaseDetailSection(
                      title: 'About the Disease',
                      icon: Icons.info_outline,
                      content: DiseaseTextFormatter.format(
                        disease.description!,
                      ),
                    ),
                  if (_hasText(disease.solution))
                    DiseaseDetailSection(
                      title: 'Treatment & Management',
                      icon: Icons.healing_outlined,
                      content: DiseaseTextFormatter.format(
                        disease.solution!,
                      ),
                    ),
                  if (disease.otherNames.isNotEmpty)
                    DiseaseDetailSection(
                      title: 'Other Names',
                      icon: Icons.list_alt,
                      content: disease.otherNames.join(', '),
                    ),
                  if (!_hasDetails)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: Text(
                          'No additional information is available '
                          'for this disease.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
