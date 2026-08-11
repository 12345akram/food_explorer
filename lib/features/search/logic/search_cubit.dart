import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/base_state.dart';
import '../../home/data/repositories/meal_repository.dart';

class SearchCubit extends Cubit<BaseState> {
  final MealRepository repository;

  SearchCubit(this.repository) : super(InitialState());

  Future<void> searchMeals(String query) async {
    if (query.trim().isEmpty) {
      emit(InitialState());
      return;
    }

    emit(LoadingState());
    try {
      final meals = await repository.searchMeals(query);
      if (meals.isEmpty) {
        emit(EmptyState(message: 'لم يتم العثور على وجبات بهذا الاسم.'));
      } else {
        emit(SuccessState(meals));
      }
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }
}