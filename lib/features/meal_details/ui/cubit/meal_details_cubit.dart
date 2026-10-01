import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/meal_details/data/Repo/MealDetails_Repo.dart';
import 'package:food_explorer/features/meal_details/ui/cubit/meal_details_state.dart';

class MealDetailsCubit extends Cubit<MaelDetailState> {
  final MealDetailsRepository repository;

  MealDetailsCubit(this.repository) : super(InitialState());

  Future<void> fetchMealDetails(String mealId) async {
    emit(LoadingState());
    final result = await repository.getMealDetails(mealId);

    result.fold(
      (failure) => emit(ErrorState(failure.message)),
      (meal) => emit(SuccessState(meal)),
    );
  }
}