part of 'send_to_cubit.dart';

abstract class SendToState {}

final class SendToInitial extends SendToState {}

final class SendToLoading extends SendToState {}

final class SendToSuccess extends SendToState {
  ChatModel chat;

  SendToSuccess({required this.chat});
}

final class SendToFailure extends SendToState {
  String message;

  SendToFailure({required this.message});
}
