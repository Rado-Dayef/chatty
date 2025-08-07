part of 'sign_up_cubit.dart';

abstract class SignUpState {}

final class SignUpInitial extends SignUpState {}

final class SignUpLoading extends SignUpState {}

final class SignUpSuccess extends SignUpState {}

final class SignUpFailure extends SignUpState {
  String message;

  SignUpFailure({required this.message});
}

final class PasswordVisibility extends SignUpState {
  bool isVisible;

  PasswordVisibility({required this.isVisible});
}
