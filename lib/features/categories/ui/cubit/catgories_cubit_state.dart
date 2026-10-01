abstract class CatgoriesState {}

class InitialState extends CatgoriesState {}

class LoadingState extends CatgoriesState {}

class SuccessState<T> extends CatgoriesState {
  final T data;
  SuccessState(this.data);
}

class EmptyState extends CatgoriesState {
  final String message;
  EmptyState([this.message = "لا توجد بيانات متوفرة حالياً."]);
}

class ErrorState extends CatgoriesState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}