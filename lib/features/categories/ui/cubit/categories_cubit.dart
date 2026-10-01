import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_explorer/features/categories/data/repo/getCategories_repo.dart';
import 'package:food_explorer/features/categories/ui/cubit/catgories_cubit_state.dart';


class CategoriesCubit extends Cubit<CatgoriesState> {
  final CategoriesRepository repository;

  CategoriesCubit(this.repository) : super(InitialState());

  Future<void> fetchMealsByCategory(String category) async {
    emit(LoadingState());
    final result = await repository.getMealsByCategory(category);

    result.fold(
      (failure) => emit(ErrorState(failure.message)),
      (meals) {
        if (meals.isEmpty) {
          emit(EmptyState('لا توجد وجبات متوفرة'));
        } else {
          emit(SuccessState(meals));
        }
      },
    );
  }
}