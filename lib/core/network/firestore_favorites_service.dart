import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreFavoritesService {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  FirestoreFavoritesService({required this.firestore, required this.auth});

  // التحقق من وجود مستخدم مسجل الدخول
  String _getUserId() {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('AUTH_ERROR'); // رمي خطأ ليقوم الـ Repo باصطياده
    }
    return userId;
  }

  // جلب المفضلة
  Future<List<Map<String, dynamic>>> getFavorites() async {
    final userId = _getUserId();
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .get();

    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  // إضافة أو إزالة من المفضلة
  Future<void> toggleFavorite(Map<String, dynamic> mealData, String mealId) async {
    final userId = _getUserId();
    final docRef = firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(mealId);

    final doc = await docRef.get();

    if (doc.exists) {
      await docRef.delete();
    } else {
      await docRef.set(mealData);
    }
  }

  // التحقق هل الوجبة في المفضلة؟
  Future<bool> isFavorite(String mealId) async {
    try {
      final userId = _getUserId();
      final doc = await firestore
          .collection('users')
          .doc(userId)
          .collection('favorites')
          .doc(mealId)
          .get();
      return doc.exists;
    } catch (e) {
      return false; // إذا لم يكن هناك مستخدم، فهي ليست في المفضلة بالطبع
    }
  }
}