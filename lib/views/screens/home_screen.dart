import 'package:chatty/constants/colors.dart';
import 'package:chatty/constants/extensions.dart';
import 'package:chatty/constants/strings.dart';
import 'package:chatty/controllers/chats_cubit/chats_cubit.dart';
import 'package:chatty/controllers/send_to_cubit/send_to_cubit.dart';
import 'package:chatty/models/chat_model.dart';
import 'package:chatty/views/widgets/text_form_field_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: AppColors.whiteColor,
        backgroundColor: AppColors.darkBlueColor,
        surfaceTintColor: AppColors.darkBlueColor,
        leading: Padding(
          padding: 10.edgeInsetsAll,
          child: InkWell(
            onTap: () {
              FirebaseAuth.instance.signOut();
            },
            child: CircleAvatar(
              backgroundColor: AppColors.whiteColor,
              child: Icon(Icons.person_outline_rounded, color: AppColors.darkBlueColor),
            ),
          ),
        ),
        title: Text("User Name"),
      ),
      body: SingleChildScrollView(
        padding: 10.edgeInsetsAll,
        child: BlocProvider(
          create: (context) => ChatsCubit(),
          child: Column(
            children: [
              BlocProvider(
                create: (context) => SendToCubit(chatsCubit: context.read<ChatsCubit>()),
                child: BlocBuilder<SendToCubit, SendToState>(
                  builder: (context, state) {
                    return Form(
                      key: context.read<SendToCubit>().formKey,
                      child: TextFormFieldWidget(
                        controller: context.read<SendToCubit>().sendToController,
                        suffixIcon: InkWell(
                          onTap: () {
                            context.read<SendToCubit>().sendTo();
                          },
                          child: state is SendToLoading ? Padding(padding: 5.edgeInsetsAll, child: CircularProgressIndicator()) : Icon(Icons.send_rounded),
                        ),
                        hintText: "Sent To....",
                      ),
                    );
                  },
                ),
              ),
              20.gap,
              BlocBuilder<ChatsCubit, ChatsState>(
                builder: (context, state) {
                  if (state is ChatsLoading) {
                    return Center(child: CircularProgressIndicator(color: AppColors.darkBlueColor));
                  } else if (state is ChatsSuccess) {
                    return ListView.separated(
                      shrinkWrap: true,
                      itemCount: state.chats.length,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (_, int index) {
                        ChatModel chat = state.chats[index];
                        return ListTile(
                          onTap: () {
                            Navigator.of(context).pushNamed(AppStrings.chatRoute, arguments: chat);
                          },
                          tileColor: AppColors.darkBlueColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          leading: CircleAvatar(backgroundColor: AppColors.whiteColor, foregroundColor: AppColors.darkBlueColor, child: Icon(Icons.person_outline_rounded)),
                          title: Text(
                            chat.otherUser.name,
                            style: TextStyle(color: AppColors.whiteColor, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            "${chat.lastMessage.sender == chat.otherUser.id ? chat.otherUser.name : "You"}: ${chat.lastMessage.message}",
                            style: TextStyle(color: AppColors.whiteColor.withAlpha(150)),
                          ),
                        );
                      },
                      separatorBuilder: (_, __) {
                        return 10.gap;
                      },
                    );
                  } else if (state is ChatsFailure) {
                    return Center(child: Text(state.message));
                  } else {
                    return Center(child: Text("Something went wrong"));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
