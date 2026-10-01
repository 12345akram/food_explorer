import 'package:dio/dio.dart';
import '../../features/meal_details/data/models/review_model.dart';

class ReviewsRemoteDataSource {
  // إذا كنت تستخدم محاكي الأندرويد: http://10.0.2.2:8000/api
  // إذا كنت تستخدم هاتفاً حقيقياً: ضع IP جهاز الكمبيوتر (مثال: http://192.168.1.10:8000/api)
  static const String laravelBaseUrl = 'http://10.0.2.2:8000/api';

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: laravelBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

// Endpoint 1
  Future<Map<String, dynamic>> getReviews(String mealId) async {
    final response = await dio.get('/meals/$mealId/reviews');
    final List list = response.data['reviews'] ?? [];
    final reviews = list.map((e) => ReviewModel.fromJson(e)).toList();

    return {
      'average_rating': (response.data['average_rating'] as num).toDouble(),
      'reviews_count': response.data['reviews_count'] as int,
      'reviews': reviews,
    };
  }

  // Endpoint 2
  Future<void> addReview(ReviewModel review) async {
    await dio.post('/meals/reviews', data: review.toJson());
  }

  // Endpoint 3
  Future<void> deleteReview(int reviewId) async {
    await dio.delete('/meals/reviews/$reviewId');
  }

  // Endpoint 4
  Future<List<dynamic>> getTopRatedMeals() async {
    final response = await dio.get('/reviews/top-rated');
    return response.data['data'] ?? [];
  
}
}