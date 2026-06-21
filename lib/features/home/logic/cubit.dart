import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebaseusernoteapp/core/model/note_model.dart';
import 'package:firebaseusernoteapp/features/home/logic/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetNoteCubit extends Cubit <GetNotesState> {

  GetNoteCubit () : super (GetNotesInitialState());

  Future getNotes () async {
    emit(GetNotesLoadingState());
    try {
     final response = await FirebaseFirestore.instance.collection("notes").get();
     final result = response.docs.map((e){
       return NoteModel.fromJson(e.data());
     }).toList();
      emit(GetNoteSuccessState(notes: result));
    } catch (e) {
      emit(GetNoteErrorState(em: e.toString()));
    }
  }
}