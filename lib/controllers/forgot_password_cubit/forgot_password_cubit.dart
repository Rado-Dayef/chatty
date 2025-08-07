import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit() : super(ForgotPasswordInitial());

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();

  void forgotPassword() async {
    try {
      if (formKey.currentState!.validate()) {
        ForgotPasswordLoading loadingState = ForgotPasswordLoading();
        emit(loadingState);
        FirebaseAuth firebaseAuth = FirebaseAuth.instance;

        await firebaseAuth.sendPasswordResetEmail(email: emailController.text.trim());

        "Email has been sent to ${emailController.text.trim()}".toString().showToast;

        Navigator.of(formKey.currentContext!).pushNamedAndRemoveUntil(AppStrings.signInRoute, (route) => false);

        ForgotPasswordSuccess successState = ForgotPasswordSuccess();
        emit(successState);
      }
    } on FirebaseException catch (error) {
      error.message.toString().showToast;
      ForgotPasswordFailure failureState = ForgotPasswordFailure(message: error.message ?? "Something went wrong");
      emit(failureState);
    } catch (error) {
      error.toString().showToast;
      ForgotPasswordFailure failureState = ForgotPasswordFailure(message: error.toString());
      emit(failureState);
    }
  }
}
