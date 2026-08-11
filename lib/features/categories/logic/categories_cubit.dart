import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/base_state.dart';
import '../../home/data/repositories/meal_repository.dart';

class CategoriesCubit extends Cubit<BaseState> {
  final MealRepository repository;

  CategoriesCubit(this.repository) : super(InitialState());

  Future<void> fetchMealsByCategory(String categoryName) async {
    emit(LoadingState());
    try {
      final meals = await repository.getMealsByCategory(categoryName);
      if (meals.isEmpty) {
        emit(EmptyState(message: 'لا توجد وجبات متوفرة لـ $categoryName'));
      } else {
        emit(SuccessState(meals));
      }
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }
}