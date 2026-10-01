import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/features/notes/ui/cubit/note_cubit_state.dart';
import 'package:food_explorer/features/notes/ui/cubit/notes_cubit.dart';
import '../../../notes/data/models/note_model.dart';
// تأكد من مسار الـ Cubit لديك
import '../../../notes/ui/notes_screen.dart';

class RecentNotesSection extends StatelessWidget {
  const RecentNotesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'أحدث ملاحظاتي 📝',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.of(context).pushNamed(NotesScreen.routName),
              child: const Text('عرض الكل',
                  style: TextStyle(color: Colors.orange,fontSize: 16)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        BlocBuilder<NotesCubit, NotesState>(
          builder: (context, noteState) {
            if (noteState is NotesLoading) {
              return const Center(
                  child: CircularProgressIndicator(color: Colors.orange));
            } else if (noteState is FecthNotesSuccess) {
              final notes = noteState.notes;

              if (notes.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    'لا توجد ملاحظات. ابدأ بكتابة أول وصفة لك!',
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }

              return SizedBox(
                height: 110,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final note = notes[index];
                    return Container(
                      width: 220,
                      margin: const EdgeInsets.only(left: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange.shade200),
                      ),
                      child: Text(
                        note.description,
                        style: const TextStyle(fontSize: 14, height: 1.4),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
