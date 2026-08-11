import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/base_state.dart';
import '../../home/data/models/meal_model.dart';
import '../data/repositories/favorites_repository.dart';

class FavoritesCubit extends Cubit<BaseState> {
  final FavoritesRepository repository;

  FavoritesCubit(this.repository) : super(InitialState());

  // جلب كافة المفضلات
  Future<void> loadFavorites() async {
    emit(LoadingState());
    try {
      final favorites = await repository.getFavorites();
      if (favorites.isEmpty) {
        emit(EmptyState(message: 'لا توجد وجبات في القائمة المفضلة لديك.'));
      } else {
        emit(SuccessState(favorites));
      }
    } catch (e) {
      emit(ErrorState('فشل في تحميل المفضلة'));
    }
  }

  // تبديل حالة المفضلة (إضافة / حذف)
  Future<void> toggleFavorite(MealModel meal) async {
    try {
      final isFav = await repository.isFavorite(meal.idMeal);
      if (isFav) {
        await repository.removeFromFavorites(meal.idMeal);
      } else {
        await repository.addToFavorites(meal);
      }
      // إعادة تحميل القائمة للتحديث في الـ UI
      await loadFavorites();
    } catch (e) {
      emit(ErrorState('فشل في تحديث المفضلة'));
    }
  }
}