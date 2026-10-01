import 'package:food_explorer/features/home/data/models/meal_model.dart';

abstract class HomeState {}

class InitialState extends HomeState {}

class LoadingState extends HomeState {}

class SuccessState<T> extends HomeState {
  final T data;
  SuccessState(this.data);
  // final MealModel meal; // استخدام المودل مباشرة هنا بدلاً من T
  // SuccessState(this.meal);
}

class EmptyState extends HomeState {
  final String message;
  EmptyState([this.message = "لا توجد بيانات متوفرة حالياً."]);
}

class ErrorState extends HomeState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}