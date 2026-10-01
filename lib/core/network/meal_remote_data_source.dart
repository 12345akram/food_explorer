import 'package:dio/dio.dart';
import 'package:food_explorer/core/constants/api_endpoints.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';
import 'package:food_explorer/features/categories/data/models/category_model.dart';

class MealRemoteDataSource {
  final Dio dio;

  MealRemoteDataSource(this.dio);

  Future<MealModel> getRandomMeal() async {
    final response = await dio.get(ApiEndpoints.randomMeal);
    final List meals = response.data['meals'];
    return MealModel.fromJson(meals.first);
  }
  

  Future<List<MealModel>> searchMeals(String query) async {
    final response = await dio.get(
      ApiEndpoints.search,
      queryParameters: {'s': query},
    );
    final List? meals = response.data['meals'];
    if (meals == null) return [];
    return meals.map((m) => MealModel.fromJson(m)).toList();
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await dio.get(ApiEndpoints.categories);
    final List categories = response.data['categories'];
    return categories.map((c) => CategoryModel.fromJson(c)).toList();
  }

  Future<List<MealModel>> getMealsByCategory(String category) async {
    final response = await dio.get(
      ApiEndpoints.filterByCategory,
      queryParameters: {'c': category},
    );
    final List? meals = response.data['meals'];
    if (meals == null) return [];
    return meals.map((m) => MealModel.fromJson(m)).toList();
  }

  Future<MealModel> getMealDetails(String id) async {
    final response = await dio.get(
      ApiEndpoints.mealDetails,
      queryParameters: {'i': id},
    );
    final List meals = response.data['meals'];
    return MealModel.fromJson(meals.first);
  }
}