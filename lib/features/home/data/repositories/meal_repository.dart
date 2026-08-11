import 'package:dio/dio.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';
import '../../../../core/network/meal_remote_data_source.dart';

import '../../../categories/data/models/category_model.dart';

class MealRepository {
  final MealRemoteDataSource remoteDataSource;

  MealRepository(this.remoteDataSource);

  // 1. جلب وجبة عشوائية
  Future<MealModel> getRandomMeal() async {
    try {
      return await remoteDataSource.getRandomMeal();
    } on DioException catch (e) {
      throw Exception('فشل الاتصال بالخادم: ${e.message}');
    } catch (e) {
      throw Exception('حدث خطأ غير متوقع: $e');
    }
  }

  // 2. البحث عن وجبة
  Future<List<MealModel>> searchMeals(String query) async {
    try {
      return await remoteDataSource.searchMeals(query);
    } catch (e) {
      throw Exception('فشل في جلب نتائج البحث');
    }
  }

  // 3. جلب التصنيفات
  Future<List<CategoryModel>> getCategories() async {
    try {
      return await remoteDataSource.getCategories();
    } catch (e) {
      throw Exception('فشل في تحميل التصنيفات');
    }
  }

  // 4. جلب وجبات حسب التصنيف
  Future<List<MealModel>> getMealsByCategory(String category) async {
    try {
      return await remoteDataSource.getMealsByCategory(category);
    } catch (e) {
      throw Exception('فشل في تحميل وجبات التصنيف');
    }
  }

  // 5. جلب تفاصيل الوجبة
  Future<MealModel> getMealDetails(String id) async {
    try {
      return await remoteDataSource.getMealDetails(id);
    } catch (e) {
      throw Exception('فشل في تحميل تفاصيل الوجبة');
    }
  }
}
