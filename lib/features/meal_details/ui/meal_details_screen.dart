import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_explorer/core/network/reviews_remote_data_source.dart';
import 'package:food_explorer/features/meal_details/ui/cubit/meal_details_state.dart';
import '../../home/data/models/meal_model.dart';
import '../data/models/review_model.dart';
import 'cubit/meal_details_cubit.dart';
import 'cubit/reviews_cubit.dart';

// 👇 استيراد الويدجت المخصصة من مجلد widgets
import 'widgets/meal_image_widget.dart';
import 'widgets/meal_header_widget.dart';
import 'widgets/meal_reviews_widget.dart';

// 👈 أصبحت Stateless بسيطة لأن الـ Cubits متوفرة مسبقاً من الـ main
class MealDetailsScreen extends StatelessWidget {
  final String mealId;

  const MealDetailsScreen({super.key, required this.mealId});

  static const String routeName = 'MealDetailsScreen';

  @override
  Widget build(BuildContext context) {
    // 👈 لا نحتاج لإنشاء BlocProvider هنا بعد الآن
    return _MealDetailsView(mealId: mealId);
  }
}

class _MealDetailsView extends StatefulWidget {
  final String mealId;

  const _MealDetailsView({required this.mealId});

  @override
  State<_MealDetailsView> createState() => _MealDetailsViewState();
}

class _MealDetailsViewState extends State<_MealDetailsView> {
  final TextEditingController _commentController = TextEditingController();
  int _selectedRating = 5;

  @override
  void initState() {
    super.initState();
    context.read<MealDetailsCubit>().fetchMealDetails(widget.mealId);
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _showAddReviewDialog() {
    final reviewsCubit = context.read<ReviewsCubit>();

    showDialog(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('أضف تقييمك للوجبة'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      icon: Icon(
                        index < _selectedRating
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.amber,
                      ),
                      onPressed: () {
                        setDialogState(() => _selectedRating = index + 1);
                      },
                    );
                  }),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _commentController,
                  decoration: const InputDecoration(
                    hintText: 'اكتب رأيك في هذه الوجبة...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_commentController.text.trim().isNotEmpty) {
                  final user = FirebaseAuth.instance.currentUser;

                  String name = 'مستخدم';
                  if (user?.displayName != null &&
                      user!.displayName!.trim().isNotEmpty) {
                    name = user.displayName!;
                  } else if (user?.email != null &&
                      user!.email!.contains('@')) {
                    name = user.email!.split('@')[0];
                  }

                  final review = ReviewModel(
                    mealId: widget.mealId.toString(),
                    userId: user?.uid ?? 'guest_123',
                    userName: name,
                    rating: _selectedRating,
                    comment: _commentController.text.trim(),
                  );

                  reviewsCubit.submitReview(review);
                  _commentController.clear();
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('إرسال'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الوجبة')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddReviewDialog,
        icon: const Icon(Icons.rate_review),
        label: const Text('تقييم الوجبة'),
      ),
      body: BlocBuilder<MealDetailsCubit, MaelDetailState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ErrorState) {
            return Center(child: Text(state.errorMessage));
          } else if (state is SuccessState<MealModel>) {
            final meal = state.data;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. استدعاء صورة الوجبة
                  MealImageWidget(imageUrl: meal.strMealThumb),
                  const SizedBox(height: 16),

                  // 2. استدعاء العنوان والمفضلة
                  MealHeaderWidget(meal: meal),
                  const Divider(height: 30),

                  // المكونات
                  const Text('المكونات:',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...meal.ingredients.map((ing) => Text('• $ing')),
                  const Divider(height: 30),

                  // طريقة التحضير
                  const Text('طريقة التحضير:',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(meal.strInstructions ?? 'لا توجد تعليمات متاحة.'),
                  const Divider(height: 40),

                  // 3. استدعاء قسم التقييمات
                  MealReviewsWidget(
                    mealId: widget.mealId,
                    currentUserId: currentUserId,
                  ),

                  const SizedBox(height: 60),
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
