import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../messaging/views/chat_messaging_view.dart';

class EmployerChatListView extends StatelessWidget {
  final String employerId;

  const EmployerChatListView({super.key, required this.employerId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chats")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("chats")
            .where("employerId", isEqualTo: employerId)
            .orderBy("lastTimestamp", descending: true)
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No chats found"));
          }

          final chatDocs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: chatDocs.length,
            itemBuilder: (_, index) {
              final doc = chatDocs[index];
              final data = doc.data() as Map<String, dynamic>;

              final chatId = data["chatId"];
              final userId = data["userId"];
              final lastMessage = data["lastMessage"] ?? "";
              final lastTimestamp = data["lastTimestamp"];

              return StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection("users")
                    .doc(userId)
                    .snapshots(),

                builder: (context, userSnap) {
                  if (!userSnap.hasData) {
                    return const ListTile(title: Text("Loading..."));
                  }

                  final userData = userSnap.data!.data() as Map<String, dynamic>?;

                  final fullName = userData?["fullName"] ?? "Unknown User";
                  final image = userData?["image"] ?? "";

                  return StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection("chats")
                        .doc(chatId)
                        .collection("messages")
                        .where("receiverId", isEqualTo: employerId)
                        .where("isRead", isEqualTo: false)
                        .snapshots(),

                    builder: (context, unreadSnap) {
                      final unreadCount = unreadSnap.data?.docs.length ?? 0;

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage:
                          image.isNotEmpty ? NetworkImage(image) : null,
                          child: image.isEmpty
                              ? const Icon(Icons.person)
                              : null,
                        ),

                        title: Text(fullName),

                        subtitle: Text(
                          lastMessage.isEmpty ? "No messages yet" : lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        trailing: unreadCount > 0
                            ? CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.red,
                          child: Text(
                            unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        )
                            : null,

                        onTap: () {
                          Get.to(() => ChatView(
                            chatId: chatId,
                            otherUserId: userId,
                            otherUserName: fullName,
                          ));
                        },
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
