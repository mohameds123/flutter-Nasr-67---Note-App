import 'package:firebase_core/firebase_core.dart';
import 'package:firebaseusernoteapp/core/utils/colors_manager.dart';
import 'package:firebaseusernoteapp/features/auth/logic/cubit.dart';
import 'package:firebaseusernoteapp/features/auth/presentation/screens/login_screen.dart';
import 'package:firebaseusernoteapp/features/home/presentaion/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            scaffoldBackgroundColor: ColorsManager.primary,
            colorScheme: .fromSeed(seedColor: Colors.deepPurple),
          ),
          home: HomeScreen()
      ),
    );
  }
}

