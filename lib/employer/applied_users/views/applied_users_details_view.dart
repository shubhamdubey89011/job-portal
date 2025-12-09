/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../messaging/views/chat_messaging_view.dart';
import '../viewmodel/applied_users_controller.dart';

class AppliedUserDetailsView extends StatelessWidget {
  final String userId;
  final String employerId;
  final String jobId;
  final String userName;
  final bool isShortlisted;
  final String? chatId;

  const AppliedUserDetailsView({
    super.key,
    required this.userId,
    required this.employerId,
    required this.jobId,
    required this.userName,
    required this.isShortlisted,
    this.chatId,
  });

  Future<Map<String, dynamic>?> _fetchUserData() async {
    final snap =
    await FirebaseFirestore.instance.collection('users').doc(userId).get();
    return snap.data();
  }

  Future<Map<String, dynamic>?> _fetchJobData() async {
    final snap =
    await FirebaseFirestore.instance.collection('jobs').doc(jobId).get();
    return snap.data();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppliedUsersController>();

    return Scaffold(
      appBar: AppBar(title: const Text("Applicant Details")),
      body: FutureBuilder(
        future: Future.wait([_fetchUserData(), _fetchJobData()]),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return const Center(child: Text("Data not found"));
          }

          final userData = snapshot.data![0] as Map<String, dynamic>?;
          final jobData = snapshot.data![1] as Map<String, dynamic>?;

          final displayName = userData?['name']?.toString() ?? userName;
          final displayPhone = userData?['phone']?.toString() ?? 'N/A';
          final displayEmail = userData?['email']?.toString() ?? 'N/A';

          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                Text("👤 Applicant Info",
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text("Name: $displayName"),
                Text("Email: $displayEmail"),
                Text("Phone: $displayPhone"),

                const Divider(height: 30),

                Text("💼 Job Info",
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text("Title: ${jobData?['title'] ?? 'N/A'}"),
                Text("Description: ${jobData?['description'] ?? 'N/A'}"),
                Text("Company: ${jobData?['company'] ?? 'N/A'}"),

                const SizedBox(height: 30),

                /// SHORTLIST BUTTON
                if (!isShortlisted)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 14)),
                    onPressed: () async {
                      // call controller.shortlistUser and grab chatId
                      final newChatId = await controller.shortlistUser(
                        jobId: jobId,
                        userId: userId,
                        employerId: employerId,
                      );

                      if (newChatId != null) {
                        Get.snackbar("Success", "User shortlisted! Chat is now available.",
                            snackPosition: SnackPosition.BOTTOM);

                        // re-open view with updated shortlist state and chatId
                        Get.off(() => AppliedUserDetailsView(
                          userId: userId,
                          employerId: employerId,
                          jobId: jobId,
                          userName: userName,
                          isShortlisted: true,
                          chatId: newChatId,
                        ));
                      } else {
                        Get.snackbar("Error", "Failed to shortlist user");
                      }
                    },
                    child: const Text("Shortlist User"),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "✅ User is already shortlisted",
                      style: TextStyle(color: Colors.green),
                    ),
                  ),

                const SizedBox(height: 20),

                /// CHAT BUTTON
                ElevatedButton.icon(
                  onPressed: (isShortlisted && (chatId?.isNotEmpty == true))
                      ? () {
                    Get.to(() => ChatView(
                      otherUserId: userId,
                      otherUserName: displayName,
                      chatId: chatId!,
                    ));
                  }
                      : null,
                  icon: const Icon(Icons.chat),
                  label: Text(isShortlisted ? "Chat with Applicant" : "Chat (Shortlist first)"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor:
                    isShortlisted ? Colors.blue : Colors.grey.shade400,
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
*/


// lib/employer/views/applied_user_details_view.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../messaging/viewmodel/chat_controller.dart';
import '../../../messaging/views/chat_messaging_view.dart';
import '../viewmodel/applied_users_controller.dart';

class AppliedUserDetailsView extends StatelessWidget {
  final String userId;
  final String employerId;
  final String jobId;
  final String userName;
  final bool isShortlisted;
  final String? chatId;

  const AppliedUserDetailsView({
    super.key,
    required this.userId,
    required this.employerId,
    required this.jobId,
    required this.userName,
    required this.isShortlisted,
    this.chatId,
  });

  Future<Map<String, dynamic>?> _fetchUserData() async {
    final snap = await FirebaseFirestore.instance.collection('users').doc(userId).get();
    return snap.data();
  }

  Future<Map<String, dynamic>?> _fetchJobData() async {
    final snap = await FirebaseFirestore.instance.collection('jobs').doc(jobId).get();
    return snap.data();
  }

  @override
  Widget build(BuildContext context) {
    final appliedController = Get.find<AppliedUsersController>();
    final chatController = Get.put(ChatController());

    return Scaffold(
      appBar: AppBar(title: const Text("Applicant Details")),
      body: FutureBuilder(
        future: Future.wait([_fetchUserData(), _fetchJobData()]),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return const Center(child: Text("Data not found"));
          }

          final userData = snapshot.data![0] as Map<String, dynamic>?;
          final jobData = snapshot.data![1] as Map<String, dynamic>?;

          final displayName = userData?['name'] ??
              userData?['displayName'] ??
              userName ??
              'N/A';
          final email = userData?['email'] ?? 'N/A';
          final phone = userData?['phone'] ?? userData?['mobile'] ?? 'N/A';

          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                Text("👤 Applicant Info", style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text("Name: $displayName"),
                Text("Email: $email"),
                Text("Phone: $phone"),
                const Divider(height: 30),
                Text("💼 Job Info", style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text("Title: ${jobData?['title'] ?? 'N/A'}"),
                Text("Description: ${jobData?['description'] ?? 'N/A'}"),
                Text("Company: ${jobData?['company'] ?? 'N/A'}"),
                const SizedBox(height: 30),

                // Shortlist button (only employer can do this in your flow)
                if (!isShortlisted)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 14)),
                    onPressed: () async {
                      final newChatId = await appliedController.shortlistUser(
                        jobId: jobId,
                        userId: userId,
                        employerId: employerId,
                      );

                      if (newChatId != null) {
                        Get.snackbar("Success", "User shortlisted! Chat is now available.", snackPosition: SnackPosition.BOTTOM);

                        Get.off(() => AppliedUserDetailsView(
                          userId: userId,
                          employerId: employerId,
                          jobId: jobId,
                          userName: displayName,
                          isShortlisted: true,
                          chatId: newChatId,
                        ));
                      } else {
                        Get.snackbar("Error", "Unable to shortlist user. Try again.");
                      }
                    },
                    child: const Text("Shortlist User"),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
                    child: const Text("✅ User is already shortlisted", style: TextStyle(color: Colors.green)),
                  ),

                const SizedBox(height: 20),

                // Chat button
                ElevatedButton.icon(
                  onPressed: isShortlisted
                      ? () {
                    if (chatId == null || chatId!.isEmpty) {
                      Get.snackbar("Error", "Chat ID missing. Shortlist again.");
                      return;
                    }
                    Get.to(() => ChatView(otherUserId: userId, otherUserName: displayName, chatId: chatId!));
                  }
                      : null,
                  icon: const Icon(Icons.chat),
                  label: Text(isShortlisted ? "Chat with Applicant" : "Chat (Shortlist first)"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: isShortlisted ? Colors.blue : Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
