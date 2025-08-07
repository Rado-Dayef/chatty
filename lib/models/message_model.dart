import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  String sender, message;
  Timestamp timestamp;

  MessageModel({required this.sender, required this.message, required this.timestamp});

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(sender: json["sender"], message: json["message"], timestamp: json["timestamp"]);
  }
}
