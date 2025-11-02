import 'package:bloc_clean_architecture/core/api_service/api_error_handler.dart';
import 'package:bloc_clean_architecture/core/widgets/auth_textfield.dart';
import 'package:bloc_clean_architecture/core/widgets/custom_button.dart';
import 'package:bloc_clean_architecture/core/widgets/spacers.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:bloc_clean_architecture/features/posts/presentation/screens/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 20),
        child: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignInScreen()),
            );
          },
          child: Text("Already Have an account? SignIn."),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              showErrorToast(context, state.message);
            }
            if (state is AuthSuccess) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false,
              );
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return Center(child: CircularProgressIndicator());
            } else {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.profile_circled, size: 100.w),
                  const VerticalSpace(height: 40),
                  AuthTextField(
                    hintText: "Enter Username",
                    controller: nameController,
                  ),
                  const VerticalSpace(height: 10),
                  AuthTextField(
                    hintText: "Enter Email",
                    controller: emailController,
                  ),
                  const VerticalSpace(height: 10),
                  AuthTextField(
                    hintText: "Enter Password",
                    controller: passwordController,
                  ),
                  const VerticalSpace(height: 30),
                  CustomButton(
                    btnText: "Sign Up",
                    onPressed: () {
                      context.read<AuthBloc>().add(
                        AuthSignUp(
                          name: nameController.text.trim(),
                          email: emailController.text.trim(),
                          password: passwordController.text.trim(),
                        ),
                      );
                    },
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
