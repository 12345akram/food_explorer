import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/meal_details/ui/cubit/meal_details_state.dart';
import '../cubit/reviews_cubit.dart';
import '../../data/models/review_model.dart';

class MealReviewsWidget extends StatelessWidget {
  final String? currentUserId;
  final String mealId;

  const MealReviewsWidget({
    super.key,
    required this.currentUserId,
    required this.mealId,
  });

  /// نافذة منبثقة لتأكيد حذف التقييم
  void _showDeleteConfirmDialog(BuildContext context, int reviewId) {
    final reviewsCubit = context.read<ReviewsCubit>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف التقييم'),
        content: const Text('هل أنت متأكد من رغبتك في حذف هذا التقييم؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              reviewsCubit.deleteReview(reviewId, mealId);
              Navigator.pop(ctx);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'التقييمات والآراء ⭐',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        ),
        const SizedBox(height: 12),
        BlocBuilder<ReviewsCubit, MaelDetailState>(
          builder: (context, reviewState) {
            if (reviewState is LoadingState) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                ),
              );
            } else if (reviewState is SuccessState<Map<String, dynamic>>) {
              final double avg = reviewState.data['average_rating'];
              final int count = reviewState.data['reviews_count'];
              final List<ReviewModel> reviews = reviewState.data['reviews'];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 28),
                      const SizedBox(width: 6),
                      Text(
                        '$avg / 5.0',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      Text('($count تقييم)',
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (reviews.isEmpty)
                    const Text(
                      'لا توجد تقييمات لهذه الوجبة بعد. كن أول من يقيّم!',
                      style: TextStyle(color: Colors.grey),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: reviews.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, i) {
                        final rev = reviews[i];
                        final bool isOwner =
                            rev.userId == currentUserId && rev.id != null;

                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: CircleAvatar(
                            backgroundColor: Colors.orange.shade100,
                            child: Text(
                              rev.userName.isNotEmpty
                                  ? rev.userName[0].toUpperCase()
                                  : 'U',
                            ),
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(rev.userName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              Row(
                                children: List.generate(
                                  rev.rating,
                                  (index) => const Icon(Icons.star,
                                      size: 16, color: Colors.amber),
                                ),
                              ),
                            ],
                          ),
                          subtitle: Text(rev.comment),
                          trailing: isOwner
                              ? IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      color: Colors.red, size: 20),
                                  onPressed: () =>
                                      _showDeleteConfirmDialog(context, rev.id!),
                                )
                              : null,
                        );
                      },
                    ),
                ],
              );
            } else if (reviewState is ErrorState) {
              return Text(
                reviewState.errorMessage,
                style: const TextStyle(color: Colors.red),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}