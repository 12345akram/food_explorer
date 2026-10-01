import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/core/network/meal_remote_data_source.dart';
import 'package:food_explorer/features/categories/data/models/category_model.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';
import 'package:food_explorer/features/home/data/repositories/meal_repository.dart';

class MealRepositoryImpl implements MealRepository {
  final MealRemoteDataSource remoteDataSource;

  MealRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, MealModel>> getRandomMeal() async {
    try {
      final meal = await remoteDataSource.getRandomMeal();
      return Right(meal);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'فشل جلب الوجبة العشوائية'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();
      return Right(categories);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'فشل جلب التصنيفات'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MealModel>>> searchMeals(String query) async {
    try {
      final meals = await remoteDataSource.searchMeals(query);
      return Right(meals);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'فشل البحث'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MealModel>>> getMealsByCategory(String category) async {
    try {
      final meals = await remoteDataSource.getMealsByCategory(category);
      return Right(meals);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'فشل تصفية الوجبات'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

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