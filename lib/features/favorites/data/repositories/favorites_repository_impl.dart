import 'package:dartz/dartz.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';
// استيراد الملف الجديد
import 'package:food_explorer/core/network/firestore_favorites_service.dart';
import 'favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FirestoreFavoritesService firestoreService;

  // حقن الاعتمادية (Dependency Injection)
  FavoritesRepositoryImpl(this.firestoreService);

  @override
  Future<Either<Failure, List<MealModel>>> getFavorites() async {
    try {
      // 1. جلب البيانات الخام من Network
      final rawData = await firestoreService.getFavorites();
      
      // 2. تحويلها إلى موديل
      final meals = rawData.map((json) => MealModel.fromJson(json)).toList();
      
      return Right(meals);
    } catch (e) {
      if (e.toString().contains('AUTH_ERROR')) {
        return const Left(AuthFailure('المستخدم غير مسجل الدخول'));
      }
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> toggleFavorite(MealModel meal) async {
    try {
      // نمرر البيانات بصيغة JSON والـ ID للخدمة
      await firestoreService.toggleFavorite(meal.toJson(), meal.idMeal);
      return const Right(null);
    } catch (e) {
      if (e.toString().contains('AUTH_ERROR')) {
        return const Left(AuthFailure('المستخدم غير مسجل الدخول'));
      }
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite(String mealId) async {
    try {
      final isFav = await firestoreService.isFavorite(mealId);
      return Right(isFav);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}