abstract class FavoritesState {}

class InitialState extends FavoritesState {}

class LoadingState extends FavoritesState {}

class SuccessState<T> extends FavoritesState {
  final T data;
  SuccessState(this.data);
}

class EmptyState extends FavoritesState {
  final String message;
  EmptyState([this.message = "لا توجد بيانات متوفرة حالياً."]);
}

class ErrorState extends FavoritesState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}