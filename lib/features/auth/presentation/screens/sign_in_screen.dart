import 'package:bloc_clean_architecture/core/api_service/api_error_handler.dart';
import 'package:bloc_clean_architecture/core/widgets/auth_textfield.dart';
import 'package:bloc_clean_architecture/core/widgets/custom_button.dart';
import 'package:bloc_clean_architecture/core/widgets/spacers.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:bloc_clean_architecture/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:bloc_clean_architecture/features/posts/presentation/screens/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 20),
        child: TextButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => SignUpScreen()),
                  (route) => false,
            );
          },
          child: Text("Don't Have an account? SignUp."),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if(state is AuthFailure) {
              showErrorToast(context, state.message);
            }
            if(state is AuthSuccess) {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomeScreen(),), (route) => false,);
            }
          },
          builder: (context, state) {
            if(state is AuthLoading) {
              return Center(child: CircularProgressIndicator(),);
            }
            else {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.profile_circled, size: 100.w),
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
                  CustomButton(btnText: "Sign In", onPressed: () {
                    context.read<AuthBloc>().add(AuthSignIn(
                        email: emailController.text.trim(),
                        password: passwordController.text.trim()
                    ));
                  }),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
