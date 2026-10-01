import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/search/data/Repo/Search_repo.dart';
import 'package:food_explorer/features/search/ui/cubit/search_cubit_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepository repository;

  SearchCubit(this.repository) : super(InitialState());

  Future<void> searchMeals(String query) async {
    if (query.trim().isEmpty) {
      emit(InitialState());
      return;
    }

    emit(LoadingState());
    final result = await repository.searchMeals(query);

    result.fold(
      (failure) => emit(ErrorState(failure.message)),
      (meals) {
        if (meals.isEmpty) {
          emit(EmptyState('لم يتم العثور على وجبات مطابقة'));
        } else {
          emit(SuccessState(meals));
        }
      },
    );
  }
}