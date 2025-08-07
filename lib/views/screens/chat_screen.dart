import 'package:chatty/models/chat_model.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ChatModel chat = ModalRoute.of(context)!.settings.arguments as ChatModel;
    return const Placeholder();
  }
}
