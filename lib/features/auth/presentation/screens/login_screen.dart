import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebaseusernoteapp/core/utils/txt_style.dart';
import 'package:firebaseusernoteapp/core/widgets/app_button.dart';
import 'package:firebaseusernoteapp/features/auth/logic/cubit.dart';
import 'package:firebaseusernoteapp/features/auth/logic/state.dart';
import 'package:firebaseusernoteapp/features/auth/presentation/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_txt_field.dart';
import '../../../createnote/presentation/create_screen.dart';
import '../../../home/presentaion/home_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  TextEditingController emilController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccessState) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => CreateNoteScreen()),
            );
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Login is Successfully")));
          } else if (state is AuthErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Try Again")));
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.only(
              left: 32.0,
              right: 32,
              bottom: 32,
              top: 100,
            ),
            child: SingleChildScrollView(
              child: Column(
                spacing: 16,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("Hi, Welcome Back! ", style: TxtStyle.font24WhiteBold),
                  SizedBox(height: 32),
                  CustomTextFormField(
                    hintText: "example@gmail.com",
                    label: "Email",
                    controller: emilController,
                    keyboardType: TextInputType.emailAddress,
                    obscureText: false,
                  ),

                  CustomTextFormField(
                    hintText: "Enter Your Password",
                    label: "Password",
                    controller: passController,
                    keyboardType: TextInputType.emailAddress,
                    obscureText: false,
                  ),
                  SizedBox(height: 32),

                  AppButton(
                    buttonWidth: 312,
                    txt: (state is AuthLoadingState) ? "Loading ..." : "Login",
                    onPress: () {
                      context.read<AuthCubit>().login(
                        userEmail: emilController.text,
                        userPass: passController.text,
                      );
                    },
                  ),
                 SizedBox(
                   height: screenHeight * 0.24,
                 ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don`t Have an account?",
                        style: TxtStyle.scoundryStyle,
                      ),
                      TextButton(
                        onPressed: () async {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupScreen(),
                            ),
                          );
                        },
                        child: Text("SignUp"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
