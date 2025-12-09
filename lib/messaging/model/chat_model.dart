import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessage {
  final String messageId;
  final String senderId;
  final String senderType;
  final String text;
  final DateTime createdAt;
  final String status;

  ChatMessage({
    required this.messageId,
    required this.senderId,
    required this.senderType,
    required this.text,
    required this.createdAt,
    this.status = 'sent',
  });

  Map<String, dynamic> toJson() => {
    'messageId': messageId,
    'senderId': senderId,
    'senderType': senderType,
    'text': text,
    'createdAt': createdAt.millisecondsSinceEpoch,
    'status': status,
  };

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    final created = json['createdAt'];
    DateTime createdAt;

    if (created is Timestamp) {
      createdAt = created.toDate();
    }
    else if (created is int) {
      createdAt = DateTime.fromMillisecondsSinceEpoch(created);
    }
    else if (created is String) {
      createdAt = DateTime.tryParse(created) ?? DateTime.now();
    }
    else {
      createdAt = DateTime.now();
    }

    return ChatMessage(
      messageId: json['messageId']?.toString() ?? '',
      senderId: json['senderId']?.toString() ?? '',
      senderType: json['senderType']?.toString() ?? 'user',
      text: json['text']?.toString() ?? '',
      createdAt: createdAt,
      status: json['status']?.toString() ?? 'sent',
    );
  }
}
