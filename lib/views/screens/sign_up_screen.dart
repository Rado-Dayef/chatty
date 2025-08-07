import 'package:chatty/constants/colors.dart';
import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:chatty/controllers/sign_up_cubit/sign_up_cubit.dart';
import 'package:chatty/views/widgets/text_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
              Text("Sign Up", style: TextStyle(color: AppColors.darkBlueColor, fontSize: 30)),
              25.gap,
              BlocProvider(
                create: (context) => SignUpCubit(),
                child: BlocBuilder<SignUpCubit, SignUpState>(
                  builder: (context, state) {
                    return Form(
                      key: context.read<SignUpCubit>().formKey,
                      child: Column(
                        children: [
                          TextFormFieldWidget(
                            labelText: "User Name",
                            prefixIcon: Icon(Icons.person_outline_rounded, color: AppColors.darkBlueColor),
                            controller: context.read<SignUpCubit>().nameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your name";
                              } else if (value.length < 4) {
                                return "Please enter valid name";
                              }
                              return null;
                            },
                          ),
                          15.gap,
                          TextFormFieldWidget(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined, color: AppColors.darkBlueColor),
                            controller: context.read<SignUpCubit>().emailController,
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
                                context.read<SignUpCubit>().toggleVisibility();
                              },
                              child: Icon(context.read<SignUpCubit>().isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: AppColors.darkBlueColor),
                            ),
                            prefixIcon: Icon(Icons.lock_outline, color: AppColors.darkBlueColor),
                            controller: context.read<SignUpCubit>().passwordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your password";
                              } else if (value.length < 8) {
                                return "Please enter valid password";
                              }
                              return null;
                            },
                          ),
                          20.gap,
                          InkWell(
                            onTap: () {
                              context.read<SignUpCubit>().signUp();
                            },
                            child: Container(
                              padding: 10.edgeInsetsAll,
                              decoration: BoxDecoration(color: AppColors.darkBlueColor, borderRadius: BorderRadius.circular(20)),
                              child: state is SignUpLoading
                                  ? const CircularProgressIndicator(color: AppColors.whiteColor)
                                  : const Text("Sign Up", style: TextStyle(color: AppColors.whiteColor, fontSize: 20)),
                            ),
                          ),
                          10.gap,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 0,
                                child: Text("Already have an account ", style: TextStyle(color: AppColors.darkBlueColor)),
                              ),
                              Expanded(
                                flex: 0,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.of(context).pushNamedAndRemoveUntil(AppStrings.signInRoute, (route) => false);
                                  },
                                  child: Text(
                                    "Sign In?",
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
