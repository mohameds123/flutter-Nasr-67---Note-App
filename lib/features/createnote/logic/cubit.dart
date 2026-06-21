import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebaseusernoteapp/core/model/note_model.dart';
import 'package:firebaseusernoteapp/features/createnote/logic/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateNoteCubit extends Cubit <CreateNoteStates> {
  CreateNoteCubit () : super (CreateNoteInitialState());

  Future createNote (NoteModel notes) async {
    emit(CreateNoteLoadingState());

    try {
      await FirebaseFirestore.instance.collection("notes").add(notes.toJson());
      emit(CreateNoteSuccessState());
    }catch (e) {
      emit(CreateNoteErrorState(
        errorMessage: e.toString()
      ));
    }
  }
}