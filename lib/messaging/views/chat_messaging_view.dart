
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/chat_model.dart';
import '../viewmodel/chat_controller.dart';

class ChatView extends StatelessWidget {
  final String otherUserId;
  final String otherUserName;
  final String chatId;

  ChatView({
    super.key,
    required this.otherUserId,
    required this.otherUserName,
    required this.chatId,
  });

  final ChatController controller = Get.put(ChatController());
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    controller.initChat(chatId, otherUserId);

    return Scaffold(
      appBar: AppBar(
        title: Text("Chat with $otherUserId"),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.messages.isEmpty) {
                return const Center(child: Text("No messages yet"));
              }

              return ListView.builder(
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final ChatMessage msg = controller.messages[index];
                  final isMe = msg.senderId == controller.auth.currentUser!.uid;

                  return Align(
                    alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.blueAccent : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        msg.text,
                        style: TextStyle(color: isMe ? Colors.white : Colors.black87),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          _buildInputField(),
        ],
      ),
    );
  }

  Widget _buildInputField() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: messageController,
                decoration: const InputDecoration(hintText: "Type your message...", border: OutlineInputBorder()),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: () async {
                final text = messageController.text.trim();
                if (text.isEmpty) return;
                await controller.sendMessage(text);
                messageController.clear();
              },
            ),
          ],
        ),
      ),
    );
  }
}
