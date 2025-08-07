part of 'sign_in_cubit.dart';

abstract class SignInState {}

final class SignInInitial extends SignInState {}

final class SignInLoading extends SignInState {}

final class SignInSuccess extends SignInState {}

final class SignInFailure extends SignInState {
  String message;
  SignInFailure({required this.message});
}

final class PasswordVisibility extends SignInState {
  bool isVisible;
  PasswordVisibility({required this.isVisible});
}
