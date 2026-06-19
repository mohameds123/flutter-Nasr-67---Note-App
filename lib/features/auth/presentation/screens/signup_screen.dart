import 'package:firebaseusernoteapp/core/utils/txt_style.dart';
import 'package:firebaseusernoteapp/core/widgets/app_button.dart';
import 'package:firebaseusernoteapp/features/auth/logic/cubit.dart';
import 'package:firebaseusernoteapp/features/auth/logic/state.dart';
import 'package:firebaseusernoteapp/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_txt_field.dart';
import '../../../home/presentaion/home_screen.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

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
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Create Account is Successfully")));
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
                  Text("Hi, Create Your Account! ", style: TxtStyle.font24WhiteBold),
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
                    txt: (state is AuthLoadingState) ? "Loading ..." : "Sign Up",
                    onPress: () {
                      context.read<AuthCubit>().signUp(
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
                        "Have an account?",
                        style: TxtStyle.scoundryStyle,
                      ),
                      TextButton(
                        onPressed: () async {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: Text("Login"),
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
