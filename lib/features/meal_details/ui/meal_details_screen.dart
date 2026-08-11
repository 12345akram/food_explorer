import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/network/base_state.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';

import '../logic/meal_details_cubit.dart';
import '../../favorites/logic/favorites_cubit.dart';
import '../../home/data/models/meal_model.dart';

class MealDetailsScreen extends StatefulWidget {
  final String mealId;

  const MealDetailsScreen({super.key, required this.mealId});

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MealDetailsCubit>().fetchMealDetails(widget.mealId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MealDetailsCubit, BaseState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const Scaffold(
              body: LoadingWidget(message: 'جاري تحميل تفاصيل الوجبة...'),
            );
          } else if (state is ErrorState) {
            return Scaffold(
              appBar: AppBar(),
              body: AppErrorWidget(
                errorMessage: state.errorMessage,
                onRetry: () => context
                    .read<MealDetailsCubit>()
                    .fetchMealDetails(widget.mealId),
              ),
            );
          } else if (state is SuccessState<MealModel>) {
            final meal = state.data;
            return CustomScrollView(
              slivers: [
                // الهيدر مع صورة الوجبة
                SliverAppBar(
                  expandedHeight: 250,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      meal.strMeal,
                      style: const TextStyle(
                        shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                      ),
                    ),
                    background: CachedNetworkImage(
                      imageUrl: meal.strMealThumb,
                      fit: BoxFit.cover,
                    ),
                  ),
                  actions: [
                    // زر إضافة/حذف من المفضلة عبر Firestore
                    IconButton(
                      icon: const Icon(Icons.favorite_border, color: Colors.red),
                      onPressed: () {
                        context.read<FavoritesCubit>().toggleFavorite(meal);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تم تحديث قائمة المفضلة في Firestore'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                // تفاصيل الوجبة والمكونات
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // التصنيف والبلد
                        Row(
                          children: [
                            Chip(
                              label: Text(meal.strCategory ?? 'عام'),
                              backgroundColor: Colors.orange.shade100,
                            ),
                            const SizedBox(width: 8),
                            if (meal.strArea != null)
                              Chip(
                                label: Text(meal.strArea!),
                                backgroundColor: Colors.blue.shade100,
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // المقادير والمكونات
                        const Text(
                          'المقادير والمكونات 🛒',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...meal.ingredients.map(
                          (ingredient) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle_outline,
                                    size: 18, color: Colors.green),
                                const SizedBox(width: 8),
                                Text(ingredient),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // طريقة التحضير
                        const Text(
                          'طريقة التحضير 👨‍🍳',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          meal.strInstructions ?? 'لا توجد تعليمات.',
                          style: const TextStyle(height: 1.5),
                        ),

                        const SizedBox(height: 24),

                        // زر يوتيوب
                        if (meal.strYoutube != null &&
                            meal.strYoutube!.isNotEmpty)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              icon: const Icon(Icons.play_arrow),
                              label: const Text('مشاهدة فيديو الوصفة على YouTube'),
                              onPressed: () async {
                                final uri = Uri.parse(meal.strYoutube!);
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(uri);
                                }
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}