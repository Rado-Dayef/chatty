part of 'chats_cubit.dart';

abstract class ChatsState {}

final class ChatsLoading extends ChatsState {}

final class ChatsSuccess extends ChatsState {
  List<ChatModel> chats;

  ChatsSuccess({required this.chats});
}

final class ChatsFailure extends ChatsState {
  String message;

  ChatsFailure({required this.message});
}
