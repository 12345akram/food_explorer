import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/home/ui/cubit/home_cubit_state.dart';
import '../../data/repositories/meal_repository.dart';

class HomeCubit extends Cubit<HomeState> {
  final MealRepository repository;

  HomeCubit(this.repository) : super(InitialState());

  Future<void> fetchHomeData() async {
    emit(LoadingState());

    final randomMealResult = await repository.getRandomMeal();
    final categoriesResult = await repository.getCategories();

    randomMealResult.fold(
      (failure) => emit(ErrorState(failure.message)),
      (meal) {
        categoriesResult.fold(
          (failure) => emit(ErrorState(failure.message)),
          (categories) => emit(SuccessState({
            'randomMeal': meal,
            'categories': categories,
          })),
        );
      },
    );
  }
}