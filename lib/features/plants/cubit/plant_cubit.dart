import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dr_plant/features/home/data/services/dio_client.dart';
import 'package:dr_plant/features/home/data/services/home_remote_data_source.dart';

sealed class PlantDetailsState {}

class PlantDetailsInitial extends PlantDetailsState {}

class PlantDetailsLoading extends PlantDetailsState {}

class PlantDetailsSuccess extends PlantDetailsState {
  final Map<String, dynamic> details;

  PlantDetailsSuccess(this.details);
}

class PlantDetailsError extends PlantDetailsState {
  final String message;

  PlantDetailsError(this.message);
}

class PlantDetailsCubit extends Cubit<PlantDetailsState> {
  PlantDetailsCubit()
      : super(PlantDetailsInitial());

  final HomeRemoteDataSource remoteDataSource =
      HomeRemoteDataSource(DioClient());

  Future<void> getPlantDetails(String slug) async {
    emit(PlantDetailsLoading());

    try {
      final details = await remoteDataSource.getPlantDetails(slug);
      emit(PlantDetailsSuccess(details));
    } catch (e) {
      emit(PlantDetailsError('Unable to load plant details.'));
    }
  }
}