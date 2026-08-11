import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// 1. استدعاء ملف التفضيلات المحلية
import 'core/utils/shared_prefs.dart';

import 'core/network/dio_client.dart';
import 'core/network/meal_remote_data_source.dart';

import 'features/home/data/repositories/meal_repository.dart';
import 'features/auth/data/repositories/auth_repository.dart';
import 'features/favorites/data/repositories/favorites_repository.dart';

import 'features/auth/logic/auth_cubit.dart';
import 'features/home/logic/home_cubit.dart';
import 'features/search/logic/search_cubit.dart';
import 'features/categories/logic/categories_cubit.dart';
import 'features/meal_details/logic/meal_details_cubit.dart';
import 'features/favorites/logic/favorites_cubit.dart';

import 'features/auth/ui/login_screen.dart';
import 'features/home/ui/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 2. تهيئة SharedPreferences هنا
  await AppPreferences.init();

  // 3. تهيئة Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final dioClient = DioClient();
  final remoteDataSource = MealRemoteDataSource(dioClient.dio);
  final mealRepository = MealRepository(remoteDataSource);
  final authRepository = AuthRepository();
  final favoritesRepository = FavoritesRepository();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(authRepository)),
        BlocProvider(create: (_) => HomeCubit(mealRepository)),
        BlocProvider(create: (_) => SearchCubit(mealRepository)),
        BlocProvider(create: (_) => CategoriesCubit(mealRepository)),
        BlocProvider(create: (_) => MealDetailsCubit(mealRepository)),
        BlocProvider(create: (_) => FavoritesCubit(favoritesRepository)),
      ],
      child: MyApp(authRepository: authRepository),
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;

  const MyApp({super.key, required this.authRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: authRepository.currentUser != null
          ? const HomeScreen()
          : const LoginScreen(),
    );
  }
}
