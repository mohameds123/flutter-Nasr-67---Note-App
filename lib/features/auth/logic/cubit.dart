import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebaseusernoteapp/features/auth/logic/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit <AuthState> {
  AuthCubit () : super (AuthInitialState());

  /// Fire base SIGN UP with email and password
  Future signUp ({
    required String userEmail,
    required String userPass,
}) async {
    emit(AuthLoadingState());

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(email: userEmail, password: userPass);
      emit(AuthSuccessState());

    }catch (e){
      emit( AuthErrorState());
    }
  }
  /// Fire base Login with email and password

  Future login ({
    required String userEmail,
    required String userPass,
  }) async {
    emit(AuthLoadingState());

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: userEmail, password: userPass);
      emit(AuthSuccessState());

    }catch (e){
      emit( AuthErrorState());
    }
  }

}