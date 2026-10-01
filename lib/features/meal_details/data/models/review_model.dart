class ReviewModel {
  final int? id;
  final String mealId;
  final String userId;
  final String userName;
  final int rating;
  final String comment;
  final String? createdAt;

  ReviewModel({
    this.id,
    required this.mealId,
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
    this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      mealId: json['meal_id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      userName: json['user_name']?.toString() ?? 'مستخدم',
      rating: json['rating'] is int ? json['rating'] : int.tryParse(json['rating'].toString()) ?? 5,
      comment: json['comment']?.toString() ?? '',
      createdAt: json['created_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'meal_id': mealId,
      'user_id': userId,
      'user_name': userName,
      'rating': rating,
      'comment': comment,
    };
  }
}