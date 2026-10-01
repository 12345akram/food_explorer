
import 'package:food_explorer/features/notes/data/models/note_model.dart';

sealed class NotesState {}

final class NotesInitial extends NotesState {}

final class NotesLoading extends NotesState {}

final class NotesFailure extends NotesState {
  final String errorMessage;

 NotesFailure( {required this.errorMessage});
}

final class AddNotesSuccess extends NotesState {}

final class FecthNotesSuccess extends NotesState {
  final List<NoteModel> notes;

  FecthNotesSuccess({required this.notes});
}

final class DeleteNotesSuccess extends NotesState {}
class UpdateNotesLoading extends NotesState {}

class UpdateNotesSuccess extends NotesState {}

// يمكنك استخدام حالة الفشل الموجودة مسبقاً (ProdcutsFailure) أو إنشاء واحدة جديدة:
class UpdateNotesFailure extends NotesState {
  final String errorMessage;
  UpdateNotesFailure(this.errorMessage);
}