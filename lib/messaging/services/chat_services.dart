// lib/messaging/services/chat_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../model/chat_model.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _uuid = Uuid();

  static String buildChatId(String employerId, String userId, String jobId) =>
      'chat_${employerId}_$userId\_$jobId';

  Future<void> createChatIfNotExists({
    required String employerId,
    required String userId,
    required String jobId,
    String initialMessage = '',
  }) async {
    final chatId = buildChatId(employerId, userId, jobId);
    final docRef = _firestore.collection('chats').doc(chatId);
    final snap = await docRef.get();
    if (!snap.exists) {
      final now = DateTime.now();
      await docRef.set({
        'chatId': chatId,
        'employerId': employerId,
        'userId': userId,
        'jobId': jobId,
        'lastMessage': initialMessage,
        'lastTimestamp': Timestamp.fromDate(now),
        'unreadForEmployer': 0,
        'unreadForUser': 0,
      });
    }
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> messagesStream(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String senderType, // 'employer' | 'user'
    required String text,
  }) async {
    final messagesRef = _firestore.collection('chats').doc(chatId).collection('messages');
    final messageId = _uuid.v4();
    final now = DateTime.now();

    final message = ChatMessage(
      messageId: messageId,
      senderId: senderId,
      senderType: senderType,
      text: text,
      createdAt: now,
      status: 'sent',
    );

    final batch = _firestore.batch();

    final newMessageRef = messagesRef.doc(messageId);
    batch.set(newMessageRef, message.toJson());

    final chatDocRef = _firestore.collection('chats').doc(chatId);
    batch.update(chatDocRef, {
      'lastMessage': text,
      'lastTimestamp': Timestamp.fromDate(now),
      // If sender is employer, increment unreadForUser
      'unreadForUser': FieldValue.increment(senderType == 'employer' ? 1 : 0),
      'unreadForEmployer': FieldValue.increment(senderType == 'user' ? 1 : 0),
    });

    await batch.commit();
  }

  Future<void> markMessagesRead({
    required String chatId,
    required String readerType,
  }) async {
    final chatDocRef = _firestore.collection('chats').doc(chatId);

    if (readerType == 'employer') {
      await chatDocRef.update({'unreadForEmployer': 0});
    } else {
      await chatDocRef.update({'unreadForUser': 0});
    }
  }

  Future<List<Map<String, dynamic>>> fetchLastMessagesForEmployer(String employerId) async {
    final q = await _firestore
        .collection('chats')
        .where('employerId', isEqualTo: employerId)
        .orderBy('lastTimestamp', descending: true)
        .get();

    return q.docs.map((d) => d.data()).toList();
  }

  Future<void> updateChatSummary({
    required String chatId,
    required String userId,
    required String employerId,
    required String senderId,
    required String text,
    String jobTitle = '',
    String employerName = '',
    String employerImage = '',
    String userName = '',
    String userImage = '',
  }) async {
    final chatDocRef = _firestore.collection('chats').doc(chatId);

    await chatDocRef.update({
      'lastMessage': text,
      'lastTimestamp': Timestamp.now(),
      'jobTitle': jobTitle,
      'employerName': employerName,
      'employerImage': employerImage,
      'userName': userName,
      'userImage': userImage,
      'unreadForUser': FieldValue.increment(senderId == employerId ? 1 : 0),
      'unreadForEmployer': FieldValue.increment(senderId == userId ? 1 : 0),
    });
  }

}
