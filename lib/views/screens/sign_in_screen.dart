import 'package:chatty/constants/colors.dart';
import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:chatty/controllers/sign_in_cubit/sign_in_cubit.dart';
import 'package:chatty/views/widgets/text_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Center(
        child: SingleChildScrollView(
          padding: 15.edgeInsetsAll,
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.darkBlueColor,
                child: Icon(Icons.person_outline_rounded, size: 50, color: AppColors.whiteColor),
              ),
              15.gap,
              Text("Sign In", style: TextStyle(color: AppColors.darkBlueColor, fontSize: 30)),
              25.gap,
              BlocProvider(
                create: (context) => SignInCubit(),
                child: BlocBuilder<SignInCubit, SignInState>(
                  builder: (context, state) {
                    return Form(
                      key: context.read<SignInCubit>().formKey,
                      child: Column(
                        children: [
                          TextFormFieldWidget(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined, color: AppColors.darkBlueColor),
                            controller: context.read<SignInCubit>().emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your email";
                              } else if (!value.contains("@")) {
                                return "Please enter valid email";
                              }
                              return null;
                            },
                          ),
                          15.gap,
                          TextFormFieldWidget(
                            labelText: "Password",
                            obscureText: state is PasswordVisibility ? state.isVisible : true,
                            suffixIcon: InkWell(
                              onTap: () {
                                context.read<SignInCubit>().toggleVisibility();
                              },
                              child: Icon(context.read<SignInCubit>().isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: AppColors.darkBlueColor),
                            ),
                            prefixIcon: Icon(Icons.lock_outline, color: AppColors.darkBlueColor),
                            controller: context.read<SignInCubit>().passwordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your password";
                              } else if (value.length < 8) {
                                return "Please enter valid password";
                              }
                              return null;
                            },
                          ),
                          5.gap,
                          Align(
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context).pushNamedAndRemoveUntil(AppStrings.forgotPasswordRoute, (route) => false);
                              },
                              child: Text(
                                "Forgot Password?",
                                style: TextStyle(color: AppColors.darkBlueColor, fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                          ),
                          20.gap,
                          InkWell(
                            onTap: () {
                              context.read<SignInCubit>().signIn();
                            },
                            child: Container(
                              padding: 10.edgeInsetsAll,
                              decoration: BoxDecoration(color: AppColors.darkBlueColor, borderRadius: BorderRadius.circular(20)),
                              child: state is SignInLoading
                                  ? const CircularProgressIndicator(color: AppColors.whiteColor)
                                  : const Text("Sign In", style: TextStyle(color: AppColors.whiteColor, fontSize: 20)),
                            ),
                          ),
                          10.gap,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 0,
                                child: Text("Don't have an account ", style: TextStyle(color: AppColors.darkBlueColor)),
                              ),
                              Expanded(
                                flex: 0,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.of(context).pushNamedAndRemoveUntil(AppStrings.signUpRoute, (route) => false);
                                  },
                                  child: Text(
                                    "Sign Up?",
                                    style: TextStyle(color: AppColors.darkBlueColor, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
