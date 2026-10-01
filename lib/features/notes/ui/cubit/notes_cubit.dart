import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_explorer/features/notes/data/Repo/notes_repository.dart';
import 'package:food_explorer/features/notes/data/models/note_model.dart';
import 'package:food_explorer/features/notes/ui/cubit/note_cubit_state.dart';


class NotesCubit extends Cubit<NotesState> {
  final NotesRepository repository;

  NotesCubit(this.repository) : super(NotesInitial());

  Future addNote({required NoteModel noteModel}) async {
    emit(NotesLoading());
    final result = await repository.addNote(noteModel: noteModel);
    result.fold(
      (failure) {
        emit(NotesFailure(errorMessage: failure.message));
      },
      (r) {
        emit(AddNotesSuccess());
      },
    );
  }

  Future deleteNotes({required String documentId}) async {
    final result = await repository.deleteNotes(documentId: documentId);
    result.fold(
      (failure) {
        emit(NotesFailure(errorMessage: failure.message));
      },
      (r) {
        emit(DeleteNotesSuccess());
        getNotes();
      },
    );
  }

  Future getNotes() async {
    final result = await repository.getNotes();
    result.fold(
      (failure) {
        emit(NotesFailure(errorMessage: failure.message));
      },
      (prodcuts) {
        emit(FecthNotesSuccess(notes: prodcuts));
      },
    );
  }
  // أضف هذه الدالة داخل كلاس ProdcutsCubit

  Future<void> updateNotest({
    required String documentId,
    required Map<String, dynamic> data,
  }) async {
    // 1. يمكنك إرسال حالة تحميل إذا أردت (اختياري)
    emit(UpdateNotesLoading());

    // 2. استدعاء الدالة من الـ Repo
    var result = await repository.updateNotest(
      documentId: documentId,
      data: data,
    );

    // 3. التعامل مع النتيجة (نجاح أو فشل)
    result.fold(
          (failure) {
        emit(NotesFailure(errorMessage: failure.message));
      },
          (success) {
        emit(UpdateNotesSuccess());
      },
    );
  }
}