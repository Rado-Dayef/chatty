import 'package:chatty/models/message_model.dart';
import 'package:chatty/models/user_model.dart';

class ChatModel {
  String id;
  List<String> users;
  UserModel otherUser;
  MessageModel lastMessage;
  List<MessageModel> messages;

  ChatModel({required this.id, required this.users, required this.messages, required this.otherUser, required this.lastMessage});

  factory ChatModel.fromJson(Map<String, dynamic> json, {required UserModel otherUser, required MessageModel lastMessage}) {
    return ChatModel(
      id: json["id"],
      otherUser: otherUser,
      lastMessage: lastMessage,
      users: List<String>.from(json["users"]),
      messages: (json["messages"] as List<dynamic>).map((message) => MessageModel.fromJson(message)).toList(),
    );
  }
}
