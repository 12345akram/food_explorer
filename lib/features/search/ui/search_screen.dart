import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/network/base_state.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/empty_widget.dart';

import '../logic/search_cubit.dart';
import '../../home/data/models/meal_model.dart';
import '../../meal_details/ui/meal_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('البحث عن وجبة 🔍'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // حقل البحث
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'اكتب اسم الوجبة بالإنجليزية (مثال: Chicken, Pasta)...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    context.read<SearchCubit>().searchMeals('');
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                context.read<SearchCubit>().searchMeals(value);
              },
            ),
            const SizedBox(height: 16),

            // نتائج البحث
            Expanded(
              child: BlocBuilder<SearchCubit, BaseState>(
                builder: (context, state) {
                  if (state is InitialState) {
                    return const EmptyWidget(
                      message: 'ابدأ بكتابة اسم الوجبة للبحث عنها',
                      icon: Icons.search_rounded,
                    );
                  } else if (state is LoadingState) {
                    return const LoadingWidget(message: 'جاري البحث عن الوجبات...');
                  } else if (state is ErrorState) {
                    return AppErrorWidget(
                      errorMessage: state.errorMessage,
                      onRetry: () => context
                          .read<SearchCubit>()
                          .searchMeals(_searchController.text),
                    );
                  } else if (state is EmptyState) {
                    return EmptyWidget(
                      message: state.message,
                      icon: Icons.search_off,
                    );
                  } else if (state is SuccessState<List<MealModel>>) {
                    final meals = state.data;
                    return ListView.builder(
                      itemCount: meals.length,
                      itemBuilder: (context, index) {
                        final meal = meals[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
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
                            title: Text(
                              meal.strMeal,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(meal.strCategory ?? ''),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      MealDetailsScreen(mealId: meal.idMeal),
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
            ),
          ],
        ),
      ),
    );
  }
}