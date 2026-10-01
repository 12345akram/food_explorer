import 'package:dartz/dartz.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';


abstract class MealDetailsRepository {
 
  Future<Either<Failure, MealModel>> getMealDetails(String mealId);
}