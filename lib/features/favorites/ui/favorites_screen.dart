import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/network/base_state.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/empty_widget.dart';

import '../logic/favorites_cubit.dart';
import '../../home/data/models/meal_model.dart';
import '../../meal_details/ui/meal_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الوجبات المفضلة (Firestore) ❤️'),
      ),
      body: BlocBuilder<FavoritesCubit, BaseState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const LoadingWidget(message: 'جاري جلب المفضلات من Firestore...');
          } else if (state is ErrorState) {
            return AppErrorWidget(
              errorMessage: state.errorMessage,
              onRetry: () => context.read<FavoritesCubit>().loadFavorites(),
            );
          } else if (state is EmptyState) {
            return EmptyWidget(
              message: state.message,
              icon: Icons.favorite_border,
            );
          } else if (state is SuccessState<List<MealModel>>) {
            final favorites = state.data;
            return ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final meal = favorites[index];
                return Dismissible(
                  key: Key(meal.idMeal),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    context.read<FavoritesCubit>().toggleFavorite(meal);
                  },
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: meal.strMealThumb,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(meal.strMeal),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        context.read<FavoritesCubit>().toggleFavorite(meal);
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MealDetailsScreen(mealId: meal.idMeal),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}