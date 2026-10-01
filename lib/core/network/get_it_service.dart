import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_explorer/core/network/Firebase_Auth_Service.dart';
import 'package:food_explorer/core/network/dio_client.dart';
import 'package:food_explorer/core/network/firestore_favorites_service.dart';
import 'package:food_explorer/core/network/meal_remote_data_source.dart';
import 'package:food_explorer/features/auth/data/repos/auth_repo_impl.dart';
import 'package:food_explorer/features/categories/data/repo/getCategories_Repo_Imp.dart';
import 'package:food_explorer/features/categories/data/repo/getCategories_repo.dart';
import 'package:food_explorer/features/favorites/data/repositories/favorites_repository.dart';
import 'package:food_explorer/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:food_explorer/features/home/data/repositories/meal_repository.dart';
import 'package:food_explorer/features/home/data/repositories/meal_repository_impl.dart';
import 'package:food_explorer/features/meal_details/data/Repo/MealDetails_Repo.dart';
import 'package:food_explorer/features/meal_details/data/Repo/MealDetails_Repo_Impl.dart';
import 'package:food_explorer/features/notes/data/Repo/notes_repository.dart';
import 'package:food_explorer/features/notes/data/Repo/notes_repository_impl.dart';
import 'package:food_explorer/features/search/data/Repo/Search_repo.dart';
import 'package:food_explorer/features/search/data/Repo/Search_repo_imp.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // تفريغ الحاوية لمنع أخطاء التكرار عند عمل Hot Restart
  await getIt.reset();

  // 0. Auth
  getIt.registerLazySingleton<AuthRepoImpl>(
    () => AuthRepoImpl(firebaseAuthService: FirebaseAuthService()),
  );

  // 1. Core / Network
  getIt.registerLazySingleton<DioClient>(() => DioClient());

  // 2. Data Sources
  getIt.registerLazySingleton<MealRemoteDataSource>(
    () => MealRemoteDataSource(getIt<DioClient>().dio),
  );

  // 3. Repositories
  getIt.registerLazySingleton<MealRepository>(
    () => MealRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<FirestoreFavoritesService>(
    () => FirestoreFavoritesService(
      firestore: FirebaseFirestore.instance,
      auth: FirebaseAuth.instance,
    ),
  );

  getIt.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(getIt<FirestoreFavoritesService>()),
  );

  getIt.registerLazySingleton<CategoriesRepository>(
    () => CategoriesRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImp(getIt()),
  );

  getIt.registerLazySingleton<MealDetailsRepository>(
    () => MealDetailsRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<NotesRepository>(
    () => NotesRepositoryImpl(getIt<FirestoreFavoritesService>()),
  );
}
