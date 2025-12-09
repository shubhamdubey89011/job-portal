import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../messaging/views/chat_messaging_view.dart';

class UserChatListView extends StatelessWidget {
  const UserChatListView({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text("My Chats")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("chat_summaries")
            .where("userId", isEqualTo: userId)
            .orderBy("lastTimestamp", descending: true)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final chats = snapshot.data!.docs;

          if (chats.isEmpty) {
            return const Center(child: Text("No chats yet"));
          }

          return ListView.builder(
            itemCount: chats.length,
            itemBuilder: (_, index) {
              final data = chats[index].data() as Map<String, dynamic>;

              final chatId = data["chatId"];
              final employerId = data["employerId"];

              final employerName = data["employerName"] ?? "Employer";
              final employerImage = data["employerImage"] ?? "";

              final jobTitle = data["jobTitle"] ?? "";
              final lastMessage = data["lastMessage"] ?? "";
              final unreadCount = data["unreadForUser"] ?? 0;

              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: employerImage.isNotEmpty
                      ? NetworkImage(employerImage)
                      : null,
                  child: employerImage.isEmpty
                      ? const Icon(Icons.business)
                      : null,
                ),

                title: Text(employerName),

                subtitle: Text(
                  lastMessage.isNotEmpty ? lastMessage : jobTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                trailing: unreadCount > 0
                    ? CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.blue,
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
                  Get.to(
                    () => ChatView(
                      chatId: chatId,
                      otherUserId: employerId,
                      otherUserName: employerName,
                    ),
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
