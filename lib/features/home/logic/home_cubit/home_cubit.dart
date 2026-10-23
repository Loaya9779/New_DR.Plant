import 'package:dio/dio.dart';
import 'package:dr_plant/core/services/home_cache_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:dr_plant/features/home/logic/home_cubit/home_state.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:dr_plant/features/home/data/services/dio_client.dart';
import 'package:dr_plant/features/home/data/services/home_remote_data_source.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final HomeRemoteDataSource remoteDataSource = HomeRemoteDataSource(
    DioClient(),
  );

  final HomeCacheService cacheService = HomeCacheService();

  static const String _homePlantsKey = 'home_plants';
  static const String _allPlantsKey = 'all_plants';

  List<PlantModel> plants = [];
  List<PlantModel> allPlants = [];
  List<DiseaseModel> diseases = [];

  bool isLoadingAllPlants = false;
  String? allPlantsError;

  Future<void> getHomeData() async {
    debugPrint('getHomeData called');

    plants = cacheService.getPlants(_homePlantsKey);

    emit(HomeLoading(plants: plants, diseases: diseases));

    try {
      final freshPlants = await remoteDataSource.getPlants(page: 1);

      plants = freshPlants;

      await cacheService.savePlants(_homePlantsKey, plants);

      emit(HomeSuccess(plants: plants, diseases: diseases));
    } catch (e) {
      emit(
        HomeError(
          error: getErrorMessage(e),
          plants: plants,
          diseases: diseases,
        ),
      );
    }
  }

  Future<void> getAllPlants({String? category}) async {
    if (isLoadingAllPlants) return;

    isLoadingAllPlants = true;
    allPlantsError = null;

    final cachedPlants = cacheService.getPlants(_allPlantsKey);

    if (cachedPlants.isNotEmpty) {
      allPlants = cachedPlants;
    } else {
      allPlants = [];
    }

    emit(HomeLoading(plants: plants, diseases: diseases));

    try {
      const int pageSize = 100;
      int page = 1;

      final List<PlantModel> freshPlants = [];

      while (true) {
        final response = await remoteDataSource.getPlants(page: page);

        if (response.isEmpty) break;

        freshPlants.addAll(response);

        if (response.length < pageSize) break;

        page++;
      }

      if (freshPlants.isNotEmpty) {
        allPlants = freshPlants;
        await cacheService.savePlants(_allPlantsKey, allPlants);
      }

      if (category != null && category.trim().isNotEmpty) {
        allPlants = allPlants
            .where(
              (plant) =>
                  plant.category.toLowerCase() == category.trim().toLowerCase(),
            )
            .toList();
      }
    } catch (e) {
      allPlantsError = getErrorMessage(e);

      if (allPlants.isEmpty) {
        allPlants = cachedPlants;
      }

      if (allPlants.isEmpty) {
        allPlantsError = getErrorMessage(e);
      }
    } finally {
      isLoadingAllPlants = false;
    }

    emit(HomeSuccess(plants: plants, diseases: diseases));
  }

  Future<void> searchPlants(String query) async {
    if (query.trim().isEmpty) {
      await getHomeData();
      return;
    }

    final normalizedQuery = query.trim();
    final cacheKey = 'search_${normalizedQuery.toLowerCase()}';

    final cachedPlants = cacheService.getPlants(cacheKey);

    if (cachedPlants.isNotEmpty) {
      plants = cachedPlants;
    }

    emit(HomeLoading(plants: plants, diseases: diseases));

    try {
      final freshPlants = await remoteDataSource.getPlants(
        page: 1,
        query: normalizedQuery,
      );

      plants = freshPlants;

      await cacheService.savePlants(cacheKey, plants);

      emit(HomeSuccess(plants: plants, diseases: diseases));
    } catch (e) {
      emit(
        HomeError(
          error: getErrorMessage(e),
          plants: plants,
          diseases: diseases,
        ),
      );
    }
  }

  String getErrorMessage(Object error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;

      if (statusCode == 401 || statusCode == 403) {
        return 'API key is invalid or access is restricted.';
      }

      if (statusCode == 429) {
        return 'API request limit exceeded.';
      }

      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return 'Connection timed out. Try again.';
      }

      return 'Unable to connect to the server.';
    }

    return error.toString();
  }
}
