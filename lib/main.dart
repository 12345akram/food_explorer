import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_explorer/core/Theme/App_thems.dart';
import 'package:food_explorer/core/cubit/Theme_Cubit.dart';
import 'package:food_explorer/core/network/reviews_remote_data_source.dart';
import 'package:food_explorer/features/auth/ui/views/auth_gate.dart';
import 'package:food_explorer/features/auth/ui/views/signup_view.dart';
import 'package:food_explorer/features/favorites/ui/favorites_screen.dart';
import 'package:food_explorer/features/meal_details/ui/cubit/reviews_cubit.dart';
import 'package:food_explorer/features/notes/ui/add_note_screen.dart';
import 'package:food_explorer/features/notes/ui/cubit/notes_cubit.dart';
import 'package:food_explorer/features/notes/ui/notes_screen.dart';
import 'package:food_explorer/features/search/ui/search_screen.dart';
import 'firebase_options.dart';
import 'core/network/get_it_service.dart';
import 'features/home/ui/cubit/home_cubit.dart';
import 'features/search/ui/cubit/search_cubit.dart';
import 'features/categories/ui/cubit/categories_cubit.dart';
import 'features/meal_details/ui/cubit/meal_details_cubit.dart';
import 'features/favorites/ui/cubit/favorites_cubit.dart';
import 'package:food_explorer/core/network/shared_preferences_singleton.dart';
import 'features/auth/ui/views/login_view.dart';
import 'features/home/ui/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Prefs.getInstance();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  setupLocator();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeCubit(getIt())),
        BlocProvider(create: (_) => SearchCubit(getIt())),
        BlocProvider(create: (_) => CategoriesCubit(getIt())),
        BlocProvider(create: (_) => MealDetailsCubit(getIt())),
        BlocProvider(create: (_) => FavoritesCubit(getIt())),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => NotesCubit(getIt())),
        BlocProvider(create: (_) => ReviewsCubit(ReviewsRemoteDataSource())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, bool>(builder: (context, isDark) {
      return ScreenUtilInit(
          designSize: const Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp(
              title: 'Food Explorer',
              debugShowCheckedModeBanner: false,
              themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
              theme: AppThem.ligth,
              darkTheme: AppThem.dark,
              initialRoute: AuthGate.routeName,
              routes: {
                SignupView.routName: (context) => const SignupView(),
                LoginView.routName: (context) => const LoginView(),
                HomeScreen.routName: (context) => const HomeScreen(),
                AuthGate.routeName: (context) => const AuthGate(),
                SearchScreen.rouetName: (context) => const SearchScreen(),
                FavoritesScreen.routName: (context) => const FavoritesScreen(),
                NotesScreen.routName: (context) => const NotesScreen(),
                AddNoteView.routeName: (context) => const AddNoteView(),
              },
            );
          });
    });
  }
}
