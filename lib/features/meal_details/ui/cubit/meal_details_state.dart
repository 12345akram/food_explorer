abstract class MaelDetailState {}

class InitialState extends MaelDetailState {}

class LoadingState extends MaelDetailState {}

class SuccessState<T> extends MaelDetailState {
  final T data;
  SuccessState(this.data);
}

class EmptyState extends MaelDetailState {
  final String message;
  EmptyState([this.message = "لا توجد بيانات متوفرة حالياً."]);
}

class ErrorState extends MaelDetailState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}