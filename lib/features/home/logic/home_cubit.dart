import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/base_state.dart';
import '../data/repositories/meal_repository.dart';

class HomeCubit extends Cubit<BaseState> {
  final MealRepository repository;

  HomeCubit(this.repository) : super(InitialState());

  Future<void> fetchHomeData() async {
    emit(LoadingState());
    try {
      final randomMeal = await repository.getRandomMeal();
      final categories = await repository.getCategories();

      emit(SuccessState({
        'randomMeal': randomMeal,
        'categories': categories,
      }));
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }
}