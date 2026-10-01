import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_explorer/core/widgets/custom_circule_progress_indicator.dart';
import 'package:food_explorer/core/utils/helpers.dart';
import 'package:food_explorer/features/notes/ui/add_note_screen.dart';
import 'package:food_explorer/features/notes/ui/cubit/note_cubit_state.dart';
import 'package:food_explorer/features/notes/ui/cubit/notes_cubit.dart';
import 'package:food_explorer/features/notes/ui/widgets/ListNotessBody.dart';

// 👈 تحويل الشاشة إلى StatefulWidget لكي نتمكن من استخدام initState
class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});
  static const String routName = 'NotesScreen';

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  void initState() {
    super.initState();
    // 👈 جلب البيانات بمجرد فتح هذه الشاشة
    context.read<NotesCubit>().getNotes();
  }

  @override
  Widget build(BuildContext context) {
    // 👈 تم إزالة BlocProvider و Builder تماماً
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Notes'),
        // تم إزالة زر الرجوع اليدوي لأن Flutter سيقوم بإضافته تلقائياً 
        // وسيقوم بعمل Pop (إغلاق الشاشة) بشكل صحيح دون تكدس الشاشات
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AddNoteView.routeName);
        },
        child: const Icon(Icons.add),
      ),
      body: BlocConsumer<NotesCubit, NotesState>(
        listener: (context, state) {
          if (state is DeleteNotesSuccess) {
            customSnackBar(
              context,
              content: 'Note deleted successfully', // تم تعديل النص ليناسب الملاحظات
              color: Colors.green,
            );
            context.read<NotesCubit>().getNotes();
          }

          if (state is UpdateNotesSuccess) {
            customSnackBar(
              context,
              content: 'Note updated successfully',
              color: Colors.blue,
            );
            context.read<NotesCubit>().getNotes();
          }

          if (state is NotesFailure) {
            customSnackBar(
              context,
              content: state.errorMessage,
              color: Colors.red,
            );
          }
        },
        builder: (context, state) {
          if (state is NotesLoading) {
            return const CustomCirculeProgressIndicator();
          }
          if (state is FecthNotesSuccess) {
            return ListNotesBody(notes: state.notes);
          }
          // في حال كانت الحالة Initial أو أي حالة أخرى
          return const SizedBox();
        },
      ),
    );
  }
}