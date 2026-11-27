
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
