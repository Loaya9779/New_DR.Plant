
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dr_plant/core/services/home_cache_service.dart';
import 'package:dr_plant/features/home/data/services/dio_client.dart';
import 'package:dr_plant/features/home/data/services/home_remote_data_source.dart';
import 'package:dr_plant/features/plants/cubit/plant_states.dart';

class PlantDetailsCubit extends Cubit<PlantDetailsState> {
  PlantDetailsCubit() : super(PlantDetailsInitial());

  final HomeRemoteDataSource remoteDataSource =
      HomeRemoteDataSource(DioClient());

  final HomeCacheService cacheService = HomeCacheService();

  Future<void> getPlantDetails(String slug) async {
    final cachedDetails = cacheService.getPlantDetails(slug);

    if (cachedDetails != null) {
      emit(PlantDetailsSuccess(cachedDetails));
    } else {
      emit(PlantDetailsLoading());
    }

    try {
      final details = await remoteDataSource.getPlantDetails(slug);

      await cacheService.savePlantDetails(slug, details);

      if (isClosed) return;

      emit(PlantDetailsSuccess(details));
    } catch (e) {
      if (isClosed) return;

      if (cachedDetails == null) {
        emit(PlantDetailsError('Unable to load plant details.'));
      }
    }
  }
}
