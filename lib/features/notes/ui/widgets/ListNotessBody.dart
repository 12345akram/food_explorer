import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/notes/data/models/note_model.dart';
import 'package:food_explorer/features/notes/ui/cubit/notes_cubit.dart';

class ListNotesBody extends StatelessWidget {
  const ListNotesBody({super.key, required this.notes});
  final List<NoteModel> notes;

  // 🟢 دالة إظهار نافذة التعديل
  void _showUpdateDialog(BuildContext context, NoteModel note) {
    final titleController = TextEditingController(text: note.title);
    final descController = TextEditingController(text: note.description);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Update Note'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext); // إغلاق النافذة
                // استدعاء دالة التعديل وتمرير القيم الجديدة
                context.read<NotesCubit>().updateNotest(
                  documentId: note.id!,
                  data: {
                    'title': titleController.text.trim(),
                    'description': descController.text.trim(),
                  },
                );
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  // 🔴 دالة إظهار نافذة الحذف (تم فصلها لترتيب الكود)
  void _showDeleteDialog(BuildContext context, NoteModel note) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Note'),
          content: const Text('Are you sure you want to delete this Note?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<NotesCubit>().deleteNotes(documentId: note.id!);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notes.length,
      separatorBuilder: (context, index) {
        return const Divider(
          thickness: 1,
          color: Colors.grey, // لون أخف للفاصل ليكون أجمل
          indent: 16,
          endIndent: 16,
        );
      },
      itemBuilder: (context, index) {
        final currentNote = notes[index];

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          
          // أيقونة الملاحظة على اليسار
          leading: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.note_alt_outlined, size: 28, color: Colors.orange),
            ],
          ),
          
          // عنوان وتفاصيل الملاحظة
          title: Text(
            currentNote.title ?? 'No Title',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              currentNote.description,
              maxLines: 2, // تحديد سطرين فقط لعدم تشويه الشاشة إذا كان النص طويلاً
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          
          // أزرار الحذف والتعديل على اليمين (بطريقة نظيفة وآمنة)
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => _showUpdateDialog(context, currentNote),
                icon: const Icon(Icons.edit_note, color: Colors.blue, size: 28),
                tooltip: 'Edit',
              ),
              IconButton(
                onPressed: () => _showDeleteDialog(context, currentNote),
                icon: const Icon(Icons.delete_outline, color: Colors.red, size: 26),
                tooltip: 'Delete',
              ),
            ],
          ),
        );
      },
    );
  }
}