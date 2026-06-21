import 'package:firebaseusernoteapp/core/model/note_model.dart';

class GetNotesState {}

class GetNotesInitialState extends GetNotesState {}

class GetNotesLoadingState extends GetNotesState {}

class GetNoteSuccessState extends GetNotesState {
  final List<NoteModel> notes;

  GetNoteSuccessState({required this.notes});
}

class GetNoteErrorState extends GetNotesState {
  final String em;

  GetNoteErrorState({required this.em});
}
