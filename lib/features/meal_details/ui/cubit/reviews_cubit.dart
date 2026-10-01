import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/meal_details/ui/cubit/meal_details_state.dart';
import '../../../../core/network/reviews_remote_data_source.dart';
import '../../data/models/review_model.dart';

class ReviewsCubit extends Cubit<MaelDetailState> {
  final ReviewsRemoteDataSource remoteDataSource;

  ReviewsCubit(this.remoteDataSource) : super(InitialState());

  Future<void> loadReviews(String mealId) async {
    emit(LoadingState());
    try {
      final result = await remoteDataSource.getReviews(mealId);
      emit(SuccessState(result));
    } catch (e) {
      emit(ErrorState('تعذر جلب التقييمات: ${e.toString()}'));
    }
  }

Future<void> submitReview(ReviewModel review) async {
  try {
    await remoteDataSource.addReview(review);
    await loadReviews(review.mealId);
  } on DioException catch (e) {
    // إظهار رسالة الخطأ الفعلية القادمة من Laravel
    final errorResponse = e.response?.data;
    emit(ErrorState('خطأ من السيرفر: ${errorResponse ?? e.message}'));
  } catch (e) {
    emit(ErrorState('تعذر إرسال التقييم: ${e.toString()}'));
  }
}
Future<void> deleteReview(int reviewId, String mealId) async {
  try {
    await remoteDataSource.deleteReview(reviewId);
    await loadReviews(mealId);
  } catch (e) {
    emit(ErrorState('تعذر حذف التقييم: ${e.toString()}'));
  }
}
}