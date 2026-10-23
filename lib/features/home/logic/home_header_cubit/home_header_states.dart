
sealed class HomeHeaderState {}

class HomeHeaderInitial extends HomeHeaderState {}

class HomeHeaderLoading extends HomeHeaderState {}

class HomeHeaderSuccess extends HomeHeaderState {
  final String name;

  HomeHeaderSuccess(this.name);
}

class HomeHeaderError extends HomeHeaderState {
  final String message;

  HomeHeaderError(this.message);
}
