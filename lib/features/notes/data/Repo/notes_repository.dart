import 'package:dartz/dartz.dart';
import 'package:food_explorer/core/errors/failures.dart';

import '../../data/models/note_model.dart';

abstract class NotesRepository {
 Future<Either<Failure, List<NoteModel>>> getNotes();
  Future<Either<Failure, void>> addNote({
    required NoteModel noteModel,
  });
  Future<Either<Failure, void>> deleteNotes({required String documentId});
  Future<Either<Failure, void>> updateNotest({required String documentId, required Map<String, dynamic> data});
}