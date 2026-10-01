import 'package:cloud_firestore/cloud_firestore.dart';


class NoteModel {
    final String? id;
  final String? title;
  final String description;


  NoteModel({
     this.id,
    required this.description,
        required this.title,
  
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
        id: json['id'],
      description: json['description'],
      title: json['title'],
  
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'title': title,
    };
  }
}
