import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/core/network/meal_remote_data_source.dart';
import 'package:food_explorer/features/home/data/models/meal_model.dart';
import 'package:food_explorer/features/search/data/Repo/Search_repo.dart';

class SearchRepositoryImp implements SearchRepository {
  final MealRemoteDataSource remoteDataSource;

SearchRepositoryImp(this.remoteDataSource);


 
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

}
