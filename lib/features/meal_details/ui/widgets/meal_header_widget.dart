import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../favorites/ui/cubit/favorites_cubit.dart';
import '../../../home/data/models/meal_model.dart';

class MealHeaderWidget extends StatelessWidget {
  final MealModel meal;

  const MealHeaderWidget({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            meal.strMeal,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.favorite, color: Colors.red),
          onPressed: () {
            context.read<FavoritesCubit>().toggleFavorite(meal);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم تحديث قائمة المفضلة')),
            );
          },
        ),
      ],
    );
  }
}