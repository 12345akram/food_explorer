import 'package:dartz/dartz.dart';
import 'package:food_explorer/core/errors/failures.dart';
import '../models/meal_model.dart';
import '../../../categories/data/models/category_model.dart';

abstract class MealRepository {
  Future<Either<Failure, MealModel>> getRandomMeal();
  Future<Either<Failure, List<CategoryModel>>> getCategories();
  Future<Either<Failure, List<MealModel>>> searchMeals(String query);
  Future<Either<Failure, List<MealModel>>> getMealsByCategory(String category);
  Future<Either<Failure, MealModel>> getMealDetails(String mealId);
}