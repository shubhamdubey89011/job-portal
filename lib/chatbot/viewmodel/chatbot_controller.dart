import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../api_services/groq_services.dart';

class ChatbotController extends GetxController {
  final GroqService _api = GroqService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var messages = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;
  var isBotAnimating = false.obs;
  var mode = "DEFAULT".obs;

  var isListening = false.obs;

  var jobCards = <Map<String, dynamic>>[].obs;
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
  }

  // ---------------- SEND MESSAGE ----------------

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMsg = {"role": "user", "text": text, "ts": Timestamp.now()};
    messages.add(userMsg);
    await _saveMessage(userMsg);

    final history = messages
        .map((m) => {"role": m["role"], "text": m["text"]})
        .toList();

    isLoading.value = true;
    isBotAnimating.value = true;     // ✅ Start animation safely
    jobCards.clear();

    try {
      final reply = await _api.chatWithGroq(text, history, mode.value);

      final botMsg = {
        "role": "assistant",
        "text": reply,
        "ts": Timestamp.now(),
      };

      messages.add(botMsg);
      await _saveMessage(botMsg);

      if (mode.value == "JOB_RECOMMENDATIONS") {
        _parseJobCards(reply);
      }

    } catch (e) {
      final botError = {
        "role": "assistant",
        "text": "Error occurred: $e",
        "ts": Timestamp.now(),
      };
      messages.add(botError);
      await _saveMessage(botError);
    } finally {
      isLoading.value = false;

      // Small delay to keep animation smooth
      await Future.delayed(const Duration(milliseconds: 300));

      isBotAnimating.value = false;    // ✅ Stop animation safely
    }
  }

  // ---------------- MODE SWITCHING ----------------

  void setMode(String newMode) {
    mode.value = newMode;
  }

  // ---------------- SAVE TO FIRESTORE ----------------

  Future<void> _saveMessage(Map<String, dynamic> msg) async {
    try {
      final uid = _auth.currentUser?.uid;
      if (uid == null) return;

      await _firestore
          .collection("chat_history")
          .doc(uid)
          .collection("messages")
          .add({
        "role": msg["role"],
        "text": msg["text"],
        "createdAt": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("Error saving chat message: $e");
    }
  }

  // ---------------- JOB CARD PARSER ----------------

  void _parseJobCards(String reply) {
    try {
      if (reply.trim().startsWith("[")) {
        final parsed = jsonDecode(reply);
        if (parsed is List) {
          jobCards.assignAll(
            parsed.map((e) => Map<String, dynamic>.from(e)).toList(),
          );
          return;
        }
      }

      if (reply.contains("JOB_CARDS_JSON:")) {
        final jsonPart = reply.split("JOB_CARDS_JSON:")[1].trim();
        final parsed = jsonDecode(jsonPart);

        if (parsed is List) {
          jobCards.assignAll(
            parsed.map((e) => Map<String, dynamic>.from(e)).toList(),
          );
        }
      }
    } catch (e) {
      print("Job parsing failed: $e");
    }
  }

  // ---------------- SCROLL CONTROLLER ----------------

  void scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }
}
