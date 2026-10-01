import 'package:dartz/dartz.dart';
import 'package:food_explorer/core/errors/failures.dart';
import '../../../home/data/models/meal_model.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, List<MealModel>>> getFavorites();
  Future<Either<Failure, void>> toggleFavorite(MealModel meal);
  Future<Either<Failure, bool>> isFavorite(String mealId);
}