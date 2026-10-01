import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/core/network/meal_remote_data_source.dart';
import 'package:food_explorer/features/categories/data/models/category_model.dart';
import 'package:food_explorer/features/categories/data/repo/getCategories_repo.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  final MealRemoteDataSource remoteDataSource;

  CategoriesRepositoryImpl(this.remoteDataSource);
  
  
  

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
  
  
  
  }