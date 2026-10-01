import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart'; // 👈 استيراد مكتبة الكاش
import 'package:food_explorer/features/favorites/ui/cubit/facvorites_cubit_state.dart';
import 'cubit/favorites_cubit.dart';
import '../../home/data/models/meal_model.dart';
import '../../meal_details/ui/meal_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  static const String routName = 'FavoritesScreen';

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
        title: const Text('وجباتي المفضلة '),
        centerTitle: true,
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          // 1. حالة التحميل
          if (state is LoadingState) {
            return const Center(child: CircularProgressIndicator(color: Colors.orange));
          } 
          
          // 2. حالة القائمة الفارغة (بتصميم أجمل)
          else if (state is EmptyState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            );
          } 
          
          // 3. حالة الخطأ
          else if (state is ErrorState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.errorMessage, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<FavoritesCubit>().loadFavorites(),
                    child: const Text('إعادة المحاولة'),
                  )
                ],
              ),
            );
          } 
          
          // 4. حالة النجاح وعرض البيانات
          else if (state is SuccessState<List<MealModel>>) {
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: state.data.length,
              itemBuilder: (context, index) {
                final meal = state.data[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    // 👈 استخدام CachedNetworkImage مع حواف دائرية
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: meal.strMealThumb,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const SizedBox(
                          width: 60,
                          height: 60,
                          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                        ),
                        errorWidget: (context, url, error) => 
                            const Icon(Icons.error, color: Colors.red),
                      ),
                    ),
                    title: Text(
                      meal.strMeal,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      tooltip: 'إزالة من المفضلة',
                      onPressed: () {
                        // حذف الوجبة وإظهار رسالة صغيرة للمستخدم
                        context.read<FavoritesCubit>().toggleFavorite(meal);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تمت الإزالة من المفضلة'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealDetailsScreen(mealId: meal.idMeal),
                      ),
                    ),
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