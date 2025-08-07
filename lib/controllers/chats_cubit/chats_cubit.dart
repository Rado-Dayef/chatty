import 'package:chatty/constants/extensions.dart';
import 'package:chatty/models/chat_model.dart';
import 'package:chatty/models/message_model.dart';
import 'package:chatty/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'chats_state.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit() : super(ChatsLoading()) {
    getUserChats();
  }

  Future<void> getUserChats() async {
    try {
      ChatsLoading loadingState = ChatsLoading();
      emit(loadingState);
      List<ChatModel> chats = [];
      FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
      String currentUserId = firebaseAuth.currentUser!.uid;
      QuerySnapshot<Map<String, dynamic>> currentUserChats = await firebaseFirestore.collection("Chats").where("users", arrayContains: currentUserId).get();
      for (var chat in currentUserChats.docs) {
        String otherUserId = chat.data()["users"][0] == currentUserId ? chat.data()["users"][1] : chat.data()["users"][0];
        DocumentSnapshot<Map<String, dynamic>> otherUserData = await firebaseFirestore.collection("Users").doc(otherUserId).get();
        UserModel otherUser = UserModel.fromJson(otherUserData.data()!);
        List messages = chat.data()["messages"];
        messages.sort((a, b) => b["timestamp"].compareTo(a["timestamp"]));
        chats.add(ChatModel.fromJson(chat.data(), otherUser: otherUser, lastMessage: MessageModel.fromJson(messages.first)));
      }
      ChatsSuccess successState = ChatsSuccess(chats: chats);
      emit(successState);
    } on FirebaseException catch (error) {
      error.message.toString().showToast;
      ChatsFailure failureState = ChatsFailure(message: error.message ?? "Something went wrong");
      emit(failureState);
    } catch (error) {
      error.toString().showToast;
      ChatsFailure failureState = ChatsFailure(message: error.toString());
      emit(failureState);
    }
  }

  void addChat(ChatModel chat) {
    if (state is ChatsSuccess) {
      List<ChatModel> chats = (state as ChatsSuccess).chats;
      ChatsSuccess successState = ChatsSuccess(chats: [...chats, chat]);
      emit(successState);
    }
  }
}
