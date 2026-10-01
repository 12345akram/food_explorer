import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/favorites/ui/cubit/facvorites_cubit_state.dart';
import '../../../home/data/models/meal_model.dart';
import '../../data/repositories/favorites_repository.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository repository;

  FavoritesCubit(this.repository) : super(InitialState());

  Future<void> loadFavorites() async {
    emit(LoadingState());
    final result = await repository.getFavorites();

    result.fold(
      (failure) => emit(ErrorState(failure.message)),
      (favorites) {
        if (favorites.isEmpty) {
          emit(EmptyState('قائمة المفضلة فارغة حالياً'));
        } else {
          emit(SuccessState(favorites));
        }
      },
    );
  }

Future<void> toggleFavorite(MealModel meal) async {
    final result = await repository.toggleFavorite(meal);
    
    result.fold(
      (failure) => emit(ErrorState(failure.message)),
      (_) {
        // إذا كنا نعرض قائمة المفضلة حالياً، نقوم بتحديثها "محلياً" بدون إظهار دائرة تحميل
        if (state is SuccessState<List<MealModel>>) {
          final currentFavorites = (state as SuccessState<List<MealModel>>).data;
          
          // ننشئ قائمة جديدة لتجنب مشاكل الـ Reference
          final updatedFavorites = List<MealModel>.from(currentFavorites);
          
          // نتحقق: إذا كانت الوجبة موجودة نحذفها، وإذا لم تكن موجودة نضيفها
          final index = updatedFavorites.indexWhere((m) => m.idMeal == meal.idMeal);
          if (index >= 0) {
            updatedFavorites.removeAt(index);
          } else {
            updatedFavorites.add(meal);
          }

          // إذا أصبحت القائمة فارغة بعد الحذف، نعرض حالة "فارغ"
          if (updatedFavorites.isEmpty) {
            emit(EmptyState('قائمة المفضلة فارغة حالياً'));
          } else {
            // نرسل القائمة المحدثة فوراً وبدون أي وميض أو تأخير
            emit(SuccessState(updatedFavorites));
          }
        } else {
          // إذا لم تكن القائمة محملة من قبل، نقوم بتحميلها بشكل طبيعي
          loadFavorites();
        }
      },
    );
  }
}