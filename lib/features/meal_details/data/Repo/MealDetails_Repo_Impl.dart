import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/core/network/meal_remote_data_source.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';
import 'package:food_explorer/features/meal_details/data/Repo/MealDetails_Repo.dart';

class MealDetailsRepositoryImpl implements MealDetailsRepository {
  final MealRemoteDataSource remoteDataSource;

  MealDetailsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, MealModel>> getMealDetails(String mealId) async {
    try {
      final meal = await remoteDataSource.getMealDetails(mealId);
      return Right(meal);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'فشل جلب تفاصيل الوجبة'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}