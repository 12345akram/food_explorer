import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreNotesService {
  final firestore = FirebaseFirestore.instance;

  Future addNotes({
    required String collection,
    required Map<String, dynamic> data,
  }) async {
    await firestore.collection(collection).add(data);
  }

  Future getUserNotes({required String collection, String? documentId}) async {
    if (documentId != null) {
      var data = await firestore.collection(collection).doc(documentId).get();
      return data.data();
    }
    var data = await firestore.collection(collection).get();
    return data.docs.map((e) => {'id': e.id, ...e.data()}).toList();
  }

  Future deleteNotes({
    required String collection,
    required String documentId,
  }) async {
    firestore.collection(collection).doc(documentId).delete();
  }
  Future updateNotes({
    required String collection,
    required String documentId,
    required Map<String, dynamic> data,
  }) async {
    await firestore.collection(collection).doc(documentId).update(data);
  }
}





// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:food_explorer/features/notes/data/models/note_model.dart';

// class FirestoreNotesService {
//   // final CollectionReference _notesCollection =
//   //     FirebaseFirestore.instance.collection('notes');
//   final fireStore = FirebaseFirestore.instance;

//   // Future<void> addNote(NoteModel note) async {
//   //   await _notesCollection.add(note.toFirestore());
//   // }
//   Future addNote(
//       {required collection, required Map<String, dynamic> data}) async {
//     await fireStore.collection(collection).add(data);
//   }

//   Future<List<NoteModel>> getUserNotes(String userId) async {
//     // جلب البيانات بدون الحاجة لفهرس مركب (بدون orderBy)
//     final snapshot =
//         await _notesCollection.where('user_id', isEqualTo: userId).get();

//     // تحويل البيانات إلى قائمة
//     List<NoteModel> notes =
//         snapshot.docs.map((doc) => NoteModel.fromFirestore(doc)).toList();

//     // ترتيب الملاحظات برمجياً (الأحدث أولاً) داخل التطبيق
//     notes.sort((a, b) {
//       if (a.createdAt == null || b.createdAt == null) return 0;
//       return b.createdAt!.compareTo(a.createdAt!); // ترتيب تنازلي
//     });

//     return notes;
//   }

//   Future<void> updateNote(String noteId, String newText) async {
//     await _notesCollection.doc(noteId).update({
//       'text': newText,
//     });
//   }

//   Future<void> deleteNote(String noteId) async {
//     await _notesCollection.doc(noteId).delete();
//   }
// }
