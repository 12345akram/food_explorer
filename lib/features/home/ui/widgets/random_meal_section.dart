import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../data/models/meal_model.dart';
import '../../../meal_details/ui/meal_details_screen.dart';

class RandomMealSection extends StatelessWidget {
  final MealModel randomMeal;

  const RandomMealSection({super.key, required this.randomMeal});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'وجبة اليوم المقترحة',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MealDetailsScreen(mealId: randomMeal.idMeal),
            ),
          ),
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                CachedNetworkImage(
                 imageUrl: randomMeal.strMealThumb,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => const Center(
                      child: Icon(Icons.error, color: Colors.red, size: 40)),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    randomMeal.strMeal,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}