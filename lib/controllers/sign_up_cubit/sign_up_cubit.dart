import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController(), emailController = TextEditingController(), passwordController = TextEditingController();
  bool isVisible = true;

  void toggleVisibility() {
    isVisible = !isVisible;
    PasswordVisibility visibilityState = PasswordVisibility(isVisible: isVisible);
    emit(visibilityState);
  }

  void signUp() async {
    try {
      if (formKey.currentState!.validate()) {
        SignUpLoading loadingState = SignUpLoading();
        emit(loadingState);
        FirebaseAuth firebaseAuth = FirebaseAuth.instance;
        FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

        await firebaseAuth.createUserWithEmailAndPassword(email: emailController.text.trim(), password: passwordController.text);

        await firebaseAuth.currentUser?.sendEmailVerification();

        String userId = firebaseAuth.currentUser!.uid;

        await firebaseFirestore.collection("Users").doc(userId).set({"id": userId, "name": nameController.text, "email": emailController.text.trim()});

        await firebaseAuth.signOut();

        Navigator.of(formKey.currentContext!).pushNamedAndRemoveUntil(AppStrings.signInRoute, (route) => false);

        SignUpSuccess successState = SignUpSuccess();
        emit(successState);
      }
    } on FirebaseException catch (error) {
      error.message.toString().showToast;
      SignUpFailure failureState = SignUpFailure(message: error.message ?? "Something went wrong");
      emit(failureState);
    } catch (error) {
      error.toString().showToast;
      SignUpFailure failureState = SignUpFailure(message: error.toString());
      emit(failureState);
    }
  }
}
