import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/search/ui/cubit/search_cubit.dart';
import 'package:food_explorer/features/search/ui/cubit/search_cubit_state.dart';
import '../../home/data/models/meal_model.dart';
import '../../meal_details/ui/meal_details_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  static const String rouetName = 'SearchScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: const InputDecoration(
            hintText: 'ابحث عن وجبة...',
            border: InputBorder.none,
          ),
          onChanged: (query) => context.read<SearchCubit>().searchMeals(query),
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is EmptyState) {
            return Center(child: Text(state.message));
          } else if (state is ErrorState) {
            return Center(child: Text(state.errorMessage));
          } else if (state is SuccessState<List<MealModel>>) {
            return ListView.builder(
              itemCount: state.data.length,
              itemBuilder: (context, index) {
                final meal = state.data[index];
                return ListTile(
                  leading: Image.network(meal.strMealThumb, width: 50, height: 50, fit: BoxFit.cover),
                  title: Text(meal.strMeal),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealDetailsScreen(mealId: meal.idMeal),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('اكتب اسم وجبة للبحث عنها'));
        },
      ),
    );
  }
}