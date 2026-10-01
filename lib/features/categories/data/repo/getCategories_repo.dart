import 'package:dartz/dartz.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';
import '../../../categories/data/models/category_model.dart';

abstract class CategoriesRepository {
 
  Future<Either<Failure, List<CategoryModel>>> getCategories();

  Future<Either<Failure, List<MealModel>>> getMealsByCategory(String category);
}