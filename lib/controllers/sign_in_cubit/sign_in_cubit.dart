import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(SignInInitial());

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController(), passwordController = TextEditingController();
  bool isVisible = true;

  void toggleVisibility() {
    isVisible = !isVisible;
    PasswordVisibility visibilityState = PasswordVisibility(isVisible: isVisible);
    emit(visibilityState);
  }

  void signIn() async {
    try {
      if(formKey.currentState!.validate()) {
        SignInLoading loadingState = SignInLoading();
        emit(loadingState);
        FirebaseAuth firebaseAuth = FirebaseAuth.instance;

        await firebaseAuth.signInWithEmailAndPassword(email: emailController.text.trim(), password: passwordController.text);

        if (firebaseAuth.currentUser!.emailVerified) {
          Navigator.of(formKey.currentContext!).pushNamedAndRemoveUntil(AppStrings.homeRoute, (route) => false);
          SignInSuccess successState = SignInSuccess();
          emit(successState);
        } else {
          await firebaseAuth.signOut();
          "Please verify your email address".showToast;
          SignInFailure failureState = SignInFailure(message: "Please verify your email address");
          emit(failureState);
        }
      }
    } on FirebaseException catch (error) {
      error.message.toString().showToast;
      SignInFailure failureState = SignInFailure(message: error.message ?? "Something went wrong");
      emit(failureState);
    } catch (error) {
      error.toString().showToast;
      SignInFailure failureState = SignInFailure(message: error.toString());
      emit(failureState);
    }
  }
}
