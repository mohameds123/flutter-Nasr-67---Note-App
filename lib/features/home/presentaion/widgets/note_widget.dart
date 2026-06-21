import 'package:firebaseusernoteapp/core/utils/colors_manager.dart';
import 'package:firebaseusernoteapp/core/utils/txt_style.dart';
import 'package:firebaseusernoteapp/features/home/logic/cubit.dart';
import 'package:firebaseusernoteapp/features/home/logic/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NoteWidget extends StatelessWidget {
  const NoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetNoteCubit, GetNotesState>(
      builder: (context, state) {
        if (state is GetNotesLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is GetNoteSuccessState) {
          return SizedBox(
            height: 500,
            child: ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Container(
                    width: 390,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: ColorsManager.foreground,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                state.notes[index].headline,
                                style: TxtStyle.noteTxtStyle,
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: ColorsManager.scoundry,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                state.notes[index].description,
                                style: TxtStyle.noteTxtStyle,
                              ),
                              Text(
                                "${state.notes[index].createAt.toDate().hour}:${state.notes[index].createAt.toDate().minute}",
                                style: TxtStyle.noteTxtStyle,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        } else if (state is GetNoteErrorState) {
          return Center(child: Text(state.em, style: TxtStyle.primaryStyle));
        }
        return SizedBox();
      },
    );
  }
}
