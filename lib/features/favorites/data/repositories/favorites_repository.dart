import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../home/data/models/meal_model.dart';

class FavoritesRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _userId => _auth.currentUser?.uid;

  // المجلد الخاص بمفضلة المستخدم الحالي: users/{userId}/favorites/
  CollectionReference<Map<String, dynamic>>? get _favCollection {
    if (_userId == null) return null;
    return _firestore.collection('users').doc(_userId).collection('favorites');
  }

  // إضافة وجبة للمفضلة
  Future<void> addToFavorites(MealModel meal) async {
    if (_favCollection == null) return;
    await _favCollection!.doc(meal.idMeal).set(meal.toFirestore());
  }

  // إزالة وجبة من المفضلة
  Future<void> removeFromFavorites(String mealId) async {
    if (_favCollection == null) return;
    await _favCollection!.doc(mealId).delete();
  }

  // التحقق هل الوجبة مضافة للمفضلة أم لا
  Future<bool> isFavorite(String mealId) async {
    if (_favCollection == null) return false;
    final doc = await _favCollection!.doc(mealId).get();
    return doc.exists;
  }

  // جلب جميع الوجبات المفضلة للمستخدم
  Future<List<MealModel>> getFavorites() async {
    if (_favCollection == null) return [];
    final snapshot = await _favCollection!.get();
    return snapshot.docs.map((doc) => MealModel.fromJson(doc.data())).toList();
  }
}