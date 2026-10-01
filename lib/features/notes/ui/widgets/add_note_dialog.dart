import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/core/widgets/custom_button.dart';
import 'package:food_explorer/core/widgets/custom_text_field.dart';
import 'package:food_explorer/features/notes/data/models/note_model.dart';
import 'package:food_explorer/features/notes/ui/cubit/notes_cubit.dart';

// تم تصحيح الاسم من AddNotetBody إلى AddNoteBody (تأكد من تعديله في الشاشة التي تستدعيه أيضاً)
class AddNoteBody extends StatefulWidget {
  const AddNoteBody({super.key});

  @override
  State<AddNoteBody> createState() => _AddNoteBodyState();
}

class _AddNoteBodyState extends State<AddNoteBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        autovalidateMode: autovalidateMode,
        child: Padding(
          padding: const EdgeInsets.all(16.0), // زيادة الحواف قليلاً ليكون التصميم أريح للعين
          child: Column(
            children: [
              const SizedBox(height: 10),
              CustomTextField(
                controller: titleController,
                labelText: 'Title', // تكبير الحرف الأول
                hintText: 'Enter note title',
                icon: Icons.title, // أيقونة العنوان أنسب من زر الإضافة
              ),
              const SizedBox(height: 16), // مسافة أكبر قليلاً بين الحقول
              CustomTextField(
                controller: descriptionController,
                labelText: 'Description',
                hintText: 'Enter note description',
                icon: Icons.description,
                obscureText: false,
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: 'Add Note', // تغيير من Add Product إلى Add Note
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    // إذا كانت الحقول صحيحة، نقوم بإضافة الملاحظة
                    await context.read<NotesCubit>().addNote(
                          noteModel: NoteModel(
                            title: titleController.text.trim(),
                            description: descriptionController.text.trim(),
                          ),
                        );
                  } else {
                    // إذا كان هناك خطأ، نقوم بتفعيل التحقق التلقائي ليظهر الخطأ للمستخدم
                    setState(() {
                      autovalidateMode = AutovalidateMode.always;
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}