abstract class BaseState {}

class InitialState extends BaseState {}

class LoadingState extends BaseState {}

class SuccessState<T> extends BaseState {
  final T data;
  SuccessState(this.data);
}

class EmptyState extends BaseState {
  final String message;
  EmptyState({this.message = "لا توجد بيانات متوفرة حالياً."});
}

class ErrorState extends BaseState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}