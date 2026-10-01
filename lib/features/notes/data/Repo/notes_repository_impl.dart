import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:food_explorer/core/errors/failures.dart';
import 'package:food_explorer/core/network/firestore_favorites_service.dart';
import 'package:food_explorer/core/network/firestore_notes_service.dart';
import 'package:food_explorer/features/notes/data/Repo/notes_repository.dart';
import 'package:food_explorer/features/notes/data/models/note_model.dart';

class NotesRepositoryImpl implements NotesRepository {
  final firebasefirestore = FirestoreNotesService();

  NotesRepositoryImpl(FirestoreFavoritesService firestoreFavoritesService);

  @override
  Future<Either<Failure, void>> addNote({required NoteModel noteModel}) async {
    try {
      await firebasefirestore.addNotes(
        collection:
            'notes', // تأكد من اسم الكولكشن هنا (يبدو أن به خطأ إملائي produts بدلاً من products، ولكن اتركها كما هي لتطابق قاعدة بياناتك)
        data: noteModel.toJson(),
      );
      return right(null);
    } catch (e) {
      log('Notes Repo add Notes catch error ${e.toString()}');
      return left(ServerFailure('Could not add Notes'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteNotes({
    required String documentId,
  }) async {
    try {
      await firebasefirestore.deleteNotes(
        collection: 'notes',
        documentId: documentId,
      );
      return right(null);
    } catch (e) {
      log('Notes Repo delete Notes catch error ${e.toString()}');
      return left(ServerFailure('Could not delete Notes'));
    }
  }

  @override
  Future<Either<Failure, List<NoteModel>>> getNotes() async {
    try {
      var data = await firebasefirestore.getUserNotes(collection: 'notes');
      List<NoteModel> products = [];
      for (var item in data) {
        products.add(NoteModel.fromJson(item));
      }
      return right(products);
    } catch (e) {
      log('Notes Repo get Notes catch error ${e.toString()}');
      return left(ServerFailure('Could not get Notes'));
    }
  }

  // 🟢 إضافة دالة التعديل (Update) هنا
  @override
  Future<Either<Failure, void>> updateNotest({
    required String documentId,
    required Map<String, dynamic> data,
  }) async {
    try {
      await firebasefirestore.updateNotes(
        collection: 'notes',
        documentId: documentId,
        data: data,
      );
      return right(null);
    } catch (e) {
      log('Notes Repo update Notes catch error ${e.toString()}');
      return left(ServerFailure('Could not update Notes'));
    }
  }
}
