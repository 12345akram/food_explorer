import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/network/base_state.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/empty_widget.dart';

import '../logic/home_cubit.dart';
import '../data/models/meal_model.dart';
import '../../categories/data/models/category_model.dart';

import '../../search/ui/search_screen.dart';
import '../../favorites/ui/favorites_screen.dart';
import '../../meal_details/ui/meal_details_screen.dart';
import '../../categories/ui/category_meals_screen.dart';
import '../../auth/logic/auth_cubit.dart';
import '../../auth/ui/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // جلب البيانات فور فتح الشاشة
    context.read<HomeCubit>().fetchHomeData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Explorer 🍳'),
        actions: [
          // زر الانتقال للبحث
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
          ),
          // زر الانتقال للمفضلة
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
          // زر تسجيل الخروج
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthCubit>().logout();
              if (mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, BaseState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const LoadingWidget(message: 'جاري جلب أشهى الوجبات...');
          } else if (state is ErrorState) {
            return AppErrorWidget(
              errorMessage: state.errorMessage,
              onRetry: () => context.read<HomeCubit>().fetchHomeData(),
            );
          } else if (state is EmptyState) {
            return EmptyWidget(message: state.message);
          } else if (state is SuccessState) {
            final Map<String, dynamic> data = state.data;
            final MealModel randomMeal = data['randomMeal'];
            final List<CategoryModel> categories = data['categories'];

            return RefreshIndicator(
              onRefresh: () => context.read<HomeCubit>().fetchHomeData(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- قسم الوجبة العشوائية ---
                    const Text(
                      'وجبة المقترحة اليوم 🎲',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    _buildRandomMealCard(context, randomMeal),

                    const SizedBox(height: 24),

                    // --- قسم التصنيفات ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'التصنيفات 📂',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${categories.length} تصنيف',
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildCategoriesList(context, categories),
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  // بطاقة الوجبة العشوائية
  Widget _buildRandomMealCard(BuildContext context, MealModel meal) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MealDetailsScreen(mealId: meal.idMeal),
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            CachedNetworkImage(
              imageUrl: meal.strMealThumb,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => const LoadingWidget(),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    meal.strMeal,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (meal.strCategory != null)
                    Text(
                      '${meal.strCategory} | ${meal.strArea ?? ""}',
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // قائمة التصنيفات الأفقية
  Widget _buildCategoriesList(BuildContext context, List<CategoryModel> categories) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryMealsScreen(categoryName: category.strCategory),
                ),
              );
            },
            child: Container(
              width: 100,
              margin: const EdgeInsets.only(left: 12),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.orange.shade50,
                    child: CachedNetworkImage(
                      imageUrl: category.strCategoryThumb,
                      width: 50,
                      height: 50,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    category.strCategory,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}