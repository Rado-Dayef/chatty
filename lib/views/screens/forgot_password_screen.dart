import 'package:chatty/constants/colors.dart';
import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:chatty/controllers/forgot_password_cubit/forgot_password_cubit.dart';
import 'package:chatty/views/widgets/text_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
              Text("Forgot Password", style: TextStyle(color: AppColors.darkBlueColor, fontSize: 30)),
              25.gap,
              BlocProvider(
                create: (context) => ForgotPasswordCubit(),
                child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                  builder: (context, state) {
                    return Form(
                      key: context.read<ForgotPasswordCubit>().formKey,
                      child: Column(
                        children: [
                          TextFormFieldWidget(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined, color: AppColors.darkBlueColor),
                            controller: context.read<ForgotPasswordCubit>().emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your email";
                              } else if (!value.contains("@")) {
                                return "Please enter valid email";
                              }
                              return null;
                            },
                          ),
                          20.gap,
                          InkWell(
                            onTap: () {
                              context.read<ForgotPasswordCubit>().forgotPassword();
                            },
                            child: Container(
                              padding: 10.edgeInsetsAll,
                              decoration: BoxDecoration(color: AppColors.darkBlueColor, borderRadius: BorderRadius.circular(20)),
                              child: state is ForgotPasswordLoading
                                  ? const CircularProgressIndicator(color: AppColors.whiteColor)
                                  : const Text("Send", style: TextStyle(color: AppColors.whiteColor, fontSize: 20)),
                            ),
                          ),
                          10.gap,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(flex: 0,child: Text("Remembered my password ", style:TextStyle(color: AppColors.darkBlueColor))),
                              Expanded(
                                flex: 0,
                                child: InkWell(onTap: (){
                                  Navigator.of(context).pushNamedAndRemoveUntil(AppStrings.signInRoute, (route) => false);

                                },child: Text("Sign In?", style: TextStyle(color: AppColors.darkBlueColor,fontWeight: FontWeight.bold))),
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
