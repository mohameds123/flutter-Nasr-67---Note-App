import 'package:firebaseusernoteapp/core/widgets/app_button.dart';
import 'package:firebaseusernoteapp/features/createnote/presentation/create_screen.dart';
import 'package:firebaseusernoteapp/features/home/logic/cubit.dart';
import 'package:firebaseusernoteapp/features/home/presentaion/widgets/note_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetNoteCubit()..getNotes(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              spacing: 32,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppButton(buttonWidth: 164, txt: "Add Note", onPress: () {
                      Navigator.push(context, MaterialPageRoute(builder: (
                          context) => CreateNoteScreen()));
                    }),
                    AppButton(buttonWidth: 164, txt: "Logout", onPress: () {}),
                  ],
                ),
                NoteWidget()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
