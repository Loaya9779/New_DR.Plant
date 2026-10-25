import 'package:dr_plant/features/home/data/model/disease_model.dart';

class DiseasePageModel {
  final List<DiseaseModel> diseases;
  final int currentPage;
  final int lastPage;
  final int total;

  const DiseasePageModel({
    required this.diseases,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });
}
