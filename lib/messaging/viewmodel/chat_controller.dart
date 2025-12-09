import 'dart:async';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/chat_model.dart';
import '../services/chat_services.dart';

class ChatController extends GetxController {
  final ChatService _chatService = ChatService();
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<ChatMessage> messages = <ChatMessage>[].obs;
  RxBool isLoading = false.obs;

  late String chatId;
  RxnString activeChatId = RxnString(null);
  RxnString otherUserId = RxnString(null);
  RxBool isEmployerView = false.obs;

  Map<String, dynamic> chatMeta = {};

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _messagesSub;

  static const String _chatMessagesKeyPrefix = 'chat_messages_';

  @override
  void onClose() {
    _messagesSub?.cancel();
    super.onClose();
  }

  Future<void> initChat(String chatId, String otherUser) async {
    activeChatId.value = chatId;
    otherUserId.value = otherUser;
    this.chatId = chatId;
    isLoading.value = true;

    final snap = await _firestore.collection('chats').doc(chatId).get();
    if (snap.exists) {
      chatMeta = snap.data()!;
      final employerId = chatMeta['employerId'] ?? '';
      isEmployerView.value = (auth.currentUser?.uid == employerId);
    }

    await _loadLocalMessages(chatId);

    _messagesSub?.cancel();
    _messagesSub = _chatService.messagesStream(chatId).listen((snap) async {
      final list = snap.docs.map((d) {
        final map = {...d.data()};
        map['messageId'] = d.id;
        return ChatMessage.fromJson(map);
      }).toList();

      messages.value = list;
      await _saveMessagesLocal(chatId, list);

      await markRead();
      isLoading.value = false;
    });
  }

  Future<void> sendMessage(String text) async {
    final id = activeChatId.value;
    if (id == null || text.trim().isEmpty) return;

    final senderId = auth.currentUser!.uid;
    final senderType = isEmployerView.value ? 'employer' : 'user';

    await _chatService.sendMessage(
      chatId: id,
      senderId: senderId,
      senderType: senderType,
      text: text,
    );

    await _chatService.updateChatSummary(
      chatId: id,
      userId: chatMeta['userId'],
      employerId: chatMeta['employerId'],
      senderId: senderId,
      text: text,
      jobTitle: chatMeta['jobTitle'] ?? '',
      employerName: chatMeta['employerName'] ?? '',
      employerImage: chatMeta['employerImage'] ?? '',
      userName: chatMeta['userName'] ?? '',
      userImage: chatMeta['userImage'] ?? '',
    );

    messages.add(ChatMessage(
      messageId: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: senderId,
      senderType: senderType,
      text: text,
      createdAt: DateTime.now(),
      status: 'sent',
    ));

    await _saveMessagesLocal(id, messages.toList());
  }

  Future<void> markRead() async {
    final id = activeChatId.value;
    if (id == null) return;
    final readerType = isEmployerView.value ? 'employer' : 'user';
    await _chatService.markMessagesRead(chatId: id, readerType: readerType);
  }

  Future<void> _saveMessagesLocal(String chatId, List<ChatMessage> list) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_chatMessagesKeyPrefix$chatId';

    final safeJson = list.map((m) {
      final map = m.toJson();
      if (map['createdAt'] is Timestamp) {
        map['createdAt'] =
            (map['createdAt'] as Timestamp).millisecondsSinceEpoch;
      } else if (map['createdAt'] is DateTime) {
        map['createdAt'] =
            (map['createdAt'] as DateTime).millisecondsSinceEpoch;
      }
      return map;
    }).toList();

    await prefs.setString(key, jsonEncode(safeJson));
  }

  Future<void> _loadLocalMessages(String chatId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_chatMessagesKeyPrefix$chatId';
    final raw = prefs.getString(key);

    if (raw == null) {
      messages.clear();
      return;
    }

    final arr = jsonDecode(raw) as List<dynamic>;
    final restored = arr.map((e) {
      final map = Map<String, dynamic>.from(e);
      if (map['createdAt'] is int) {
        map['createdAt'] =
            Timestamp.fromMillisecondsSinceEpoch(map['createdAt']);
      }
      return ChatMessage.fromJson(map);
    }).toList();

    messages.value = restored;
  }
}
