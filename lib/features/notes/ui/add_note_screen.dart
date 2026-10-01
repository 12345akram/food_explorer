import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/core/utils/helpers.dart';
import 'package:food_explorer/features/notes/ui/cubit/note_cubit_state.dart';
import 'package:food_explorer/features/notes/ui/cubit/notes_cubit.dart';
import 'package:food_explorer/features/notes/ui/notes_screen.dart';
import 'package:food_explorer/features/notes/ui/widgets/add_note_dialog.dart';

class AddNoteView extends StatelessWidget {
  const AddNoteView({super.key});
  static const String routeName = 'addNoteView';

  @override
  Widget build(BuildContext context) {
    // 👈 تم إزالة BlocProvider لأننا وفرناه في main.dart
    return Scaffold(
      appBar: AppBar(title: const Text('Add Note')),
      body: BlocListener<NotesCubit, NotesState>(
        listener: (context, state) {
          if (state is NotesFailure) {
            customSnackBar(
              context,
              content: state.errorMessage,
              color: Colors.red,
            );
          }
          if (state is AddNotesSuccess) {
            customSnackBar(
              context,
              content: 'Note created successfully', // تم تصحيح الكلمة هنا
              color: Colors.green,
            );
            // العودة إلى شاشة الملاحظات
            Navigator.of(context).pushReplacementNamed(NotesScreen.routName);
          }
        },
        child:
            const AddNoteBody(), // تأكد من إضافة const هنا إذا كان الكلاس يدعمها
      ),
    );
  }
}
