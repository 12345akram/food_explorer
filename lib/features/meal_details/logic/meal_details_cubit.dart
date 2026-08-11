import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/base_state.dart';
import '../../home/data/repositories/meal_repository.dart';

class MealDetailsCubit extends Cubit<BaseState> {
  final MealRepository repository;

  MealDetailsCubit(this.repository) : super(InitialState());

  Future<void> fetchMealDetails(String mealId) async {
    emit(LoadingState());
    try {
      final meal = await repository.getMealDetails(mealId);
      emit(SuccessState(meal));
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }
}