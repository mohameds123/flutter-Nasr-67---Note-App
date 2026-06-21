import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebaseusernoteapp/core/model/note_model.dart';
import 'package:firebaseusernoteapp/core/utils/colors_manager.dart';
import 'package:firebaseusernoteapp/core/widgets/app_button.dart';
import 'package:firebaseusernoteapp/core/widgets/app_txt_field.dart';
import 'package:firebaseusernoteapp/features/createnote/logic/cubit.dart';
import 'package:firebaseusernoteapp/features/createnote/logic/state.dart';
import 'package:firebaseusernoteapp/features/home/presentaion/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/txt_style.dart';

class CreateNoteScreen extends StatelessWidget {
  CreateNoteScreen({super.key});

  TextEditingController headlineController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateNoteCubit(),
      child: Scaffold(
        body: BlocConsumer<CreateNoteCubit, CreateNoteStates>(
          listener: (context, state) {
            if (state is CreateNoteSuccessState) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            } else if (state is CreateNoteErrorState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Login is Successfully")));
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 31.0,vertical: 31),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 16,
                  children: [
                    Row(
                      children: [
                        IconButton(onPressed: (){Navigator.pop(context);}, icon:Icon(Icons.arrow_back_ios,color: ColorsManager.scoundry) ),
                      ],
                    ),
                    SizedBox(height: 32,),
                
                    Text("Create Your Note! ", style: TxtStyle.font24WhiteBold),
                    SizedBox(height: 16,),
                
                    CustomTextFormField(
                      label: "HeadLine",
                      hintText: "Enter Headline",
                      controller: headlineController,
                    ),
                    CustomTextFormField(
                      label: "Description",
                      hintText: "Enter Note Details",
                      controller: descriptionController,
                    ),
                    SizedBox(
                      height: 64,
                    ),
                    AppButton(
                      buttonWidth: 312,
                      txt: "Create",
                      onPress: () {
                        context.read<CreateNoteCubit>().createNote(
                          NoteModel(
                            headline: headlineController.text,
                            description: descriptionController.text,
                            createAt: Timestamp.now(),
                          ),
                        );
                      },
                    ),
                    AppButton(
                      buttonWidth: 312,
                      txt: "Select Media",
                      onPress: () {},
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
