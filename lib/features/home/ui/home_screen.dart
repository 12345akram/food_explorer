import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_explorer/core/cubit/Theme_Cubit.dart';
import 'package:food_explorer/features/home/ui/cubit/home_cubit_state.dart';
import 'package:food_explorer/features/notes/ui/cubit/notes_cubit.dart';
import 'package:food_explorer/features/notes/ui/notes_screen.dart';
import 'cubit/home_cubit.dart';
import '../data/models/meal_model.dart';
import '../../categories/data/models/category_model.dart';
import '../../search/ui/search_screen.dart';
import '../../favorites/ui/favorites_screen.dart';
import '../../auth/ui/views/login_view.dart';
// 👈 استدعاء الويدجت من المجلد الجديد
import 'widgets/random_meal_section.dart';
import 'widgets/recent_notes_section.dart';
import 'widgets/categories_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().fetchHomeData();

    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId != null) {
      context.read<NotesCubit>().getNotes();
    }
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Meal Explorer 🍳'),
      actions: [
        IconButton(
            icon: const Icon(Icons.search),
            onPressed: () =>
                Navigator.of(context).pushNamed(SearchScreen.rouetName)),
        BlocBuilder<ThemeCubit, bool>(
          builder: (context, isDark) {
            return Switch(
              value: isDark,
              onChanged: (value) => context.read<ThemeCubit>().toggleTheme(),
            );
          },
        ),
        IconButton(
            icon: const Icon(Icons.book),
            tooltip: 'مفكرة الطبخ',
            onPressed: () =>
                Navigator.of(context).pushNamed(NotesScreen.routName)),
        IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () =>
                Navigator.of(context).pushNamed(FavoritesScreen.routName)),
        IconButton(
          icon: const Icon(Icons.exit_to_app),
          onPressed: () async {
            await FirebaseAuth.instance.signOut();
            if (context.mounted) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginView()),
                (route) => false,
              );
            }
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ErrorState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.errorMessage),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<HomeCubit>().fetchHomeData(),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          } else if (state is SuccessState<Map<String, dynamic>>) {
            final MealModel randomMeal = state.data['randomMeal'];
            final List<CategoryModel> categories = state.data['categories'];

            // 👈 الشاشة الرئيسية الآن تقرأ ببساطة ووضوح تام!
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RandomMealSection(randomMeal: randomMeal),
                  const SizedBox(height: 24),
                  const RecentNotesSection(),
                  const SizedBox(height: 24),
                  CategoriesSection(categories: categories),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
