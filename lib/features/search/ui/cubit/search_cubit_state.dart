abstract class SearchState {}

class InitialState extends SearchState {}

class LoadingState extends SearchState {}

class SuccessState<T> extends SearchState {
  final T data;
  SuccessState(this.data);
}

class EmptyState extends SearchState {
  final String message;
  EmptyState([this.message = "لا توجد بيانات متوفرة حالياً."]);
}

class ErrorState extends SearchState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}