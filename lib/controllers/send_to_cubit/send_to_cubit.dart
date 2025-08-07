import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:chatty/controllers/chats_cubit/chats_cubit.dart';
import 'package:chatty/models/chat_model.dart';
import 'package:chatty/models/message_model.dart';
import 'package:chatty/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'send_to_state.dart';

class SendToCubit extends Cubit<SendToState> {
  ChatsCubit chatsCubit;

  SendToCubit({required this.chatsCubit}) : super(SendToInitial());

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController sendToController = TextEditingController();

  Future<void> sendTo() async {
    try {
      SendToLoading loadingState = SendToLoading();
      emit(loadingState);
      FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
      QuerySnapshot<Map<String, dynamic>> otherUserData = await firebaseFirestore.collection("Users").where("email", isEqualTo: sendToController.text.trim()).get();
      if (otherUserData.docs.isEmpty) {
        "User not found".showToast;
        SendToFailure failureState = SendToFailure(message: "User not found");
        emit(failureState);
      } else {
        UserModel otherUser = UserModel.fromJson(otherUserData.docs.first.data());
        String currentUserId = firebaseAuth.currentUser!.uid;
        String otherUserId = otherUser.id;
        "currentUserId-otherUserId";
        "otherUserId-currentUserId";
        DocumentSnapshot<Map<String, dynamic>> chatData1 = await firebaseFirestore.collection("Chats").doc("$currentUserId-$otherUserId").get();
        DocumentSnapshot<Map<String, dynamic>> chatData2 = await firebaseFirestore.collection("Chats").doc("$otherUserId-$currentUserId").get();
        if (chatData1.exists || chatData2.exists) {
          DocumentSnapshot<Map<String, dynamic>> chatData = chatData1.exists ? chatData1 : chatData2;
          List messages = chatData.data()!["messages"];
          messages.sort((a, b) => b["timestamp"].compareTo(a["timestamp"]));
          ChatModel chat = ChatModel.fromJson(chatData.data()!, otherUser: otherUser, lastMessage: messages.first);
          SendToSuccess successState = SendToSuccess(chat: chat);
          emit(successState);
          Navigator.of(formKey.currentContext!).pushNamed(AppStrings.chatRoute, arguments: chat);
        } else {
          Map<String, dynamic> chatData = {
            "id": "$currentUserId-$otherUserId",
            "users": [currentUserId, otherUserId],
            "messages": [
              {"message": "Hi There", "sender": currentUserId, "timestamp": Timestamp.now()},
            ],
          };
          await firebaseFirestore.collection("Chats").doc(chatData["id"]).set(chatData).then((value) {
            ChatModel chat = ChatModel.fromJson(chatData, otherUser: otherUser, lastMessage: MessageModel.fromJson(chatData["messages"].first));
            chatsCubit.addChat(chat);
            SendToSuccess successState = SendToSuccess(chat: chat);
            emit(successState);
            Navigator.of(formKey.currentContext!).pushNamed(AppStrings.chatRoute, arguments: chat);
          });
        }
      }
    } on FirebaseException catch (error) {
      error.message.toString().showToast;
      SendToFailure failureState = SendToFailure(message: error.message ?? "Something went wrong");
      emit(failureState);
    } catch (error) {
      error.toString().showToast;
      SendToFailure failureState = SendToFailure(message: error.toString());
      emit(failureState);
    }
  }
}
