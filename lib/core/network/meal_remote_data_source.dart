import 'package:dio/dio.dart';
import '../network/api_endpoints.dart';
import '../../features/home/data/models/meal_model.dart';
import '../../features/categories/data/models/category_model.dart';

class MealRemoteDataSource {
  final Dio dio;

  MealRemoteDataSource(this.dio);

  // 1. جلب وجبة عشوائية (random.php)
  Future<MealModel> getRandomMeal() async {
    final response = await dio.get(ApiEndpoints.randomMeal);
    final List meals = response.data['meals'];
    return MealModel.fromJson(meals.first);
  }

  // 2. البحث عن وجبة بالاسم (search.php?s={mealName})
  Future<List<MealModel>> searchMeals(String query) async {
    final response = await dio.get(
      ApiEndpoints.search,
      queryParameters: {'s': query},
    );
    final List? meals = response.data['meals'];
    if (meals == null) return [];
    return meals.map((m) => MealModel.fromJson(m)).toList();
  }

  // 3. جلب قائمة التصنيفات (categories.php)
  Future<List<CategoryModel>> getCategories() async {
    final response = await dio.get(ApiEndpoints.categories);
    final List categories = response.data['categories'];
    return categories.map((c) => CategoryModel.fromJson(c)).toList();
  }

  // 4. جلب وجبات حسب تصنيف معين (filter.php?c={category})
  Future<List<MealModel>> getMealsByCategory(String category) async {
    final response = await dio.get(
      ApiEndpoints.filterByCategory,
      queryParameters: {'c': category},
    );
    final List? meals = response.data['meals'];
    if (meals == null) return [];
    return meals.map((m) => MealModel.fromJson(m)).toList();
  }

  // 5. جلب تفاصيل وجبة بالـ ID (lookup.php?i={mealId})
  Future<MealModel> getMealDetails(String id) async {
    final response = await dio.get(
      ApiEndpoints.mealDetails,
      queryParameters: {'i': id},
    );
    final List meals = response.data['meals'];
    return MealModel.fromJson(meals.first);
  }
}