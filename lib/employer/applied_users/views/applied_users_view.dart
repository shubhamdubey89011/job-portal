/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/applied_user_model.dart';
import '../viewmodel/applied_users_controller.dart';
import 'applied_users_details_view.dart';

class AppliedUsersView extends StatelessWidget {
  final List<AppliedUserModel> appliedUsers;

  const AppliedUsersView({super.key, required this.appliedUsers});

  Future<String?> _getEmployerId() async {
    final prefs = await SharedPreferences.getInstance();
    // Key used for logged-in employer id — update to your app key if different
    return prefs.getString("userId");
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppliedUsersController(appliedUsers));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Applied Users"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.appliedUsers.isEmpty) {
          return const Center(
            child: Text(
              "No users have applied yet",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        return FutureBuilder<String?>(
          future: _getEmployerId(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }

            final employerId = snapshot.data;
            if (employerId == null || employerId.isEmpty) {
              return const Center(child: Text("Employer ID missing"));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: controller.appliedUsers.length,
              itemBuilder: (context, index) {
                final user = controller.appliedUsers[index];
                final userName = controller.getUserName(user);
                final email = controller.getEmail(user);

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    onTap: () {
                      if (user.userId == null || user.userId!.isEmpty) {
                        Get.snackbar("Error", "Invalid user ID");
                        return;
                      }
                      if (user.jobId == null || user.jobId!.isEmpty) {
                        Get.snackbar("Error", "Job ID missing for user.");
                        return;
                      }

                      Get.to(() => AppliedUserDetailsView(
                        userId: user.userId!,
                        employerId: employerId,
                        jobId: user.jobId!,
                        userName: user.userName ?? "Applicant",
                        isShortlisted: user.isShortlisted ?? false,
                        chatId: user.chatId,
                      ));
                    },
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : "?",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(userName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(email),
                        Text("Company: ${user.company ?? 'N/A'}"),
                        if (user.phone?.isNotEmpty == true)
                          Text("Phone: ${user.phone}"),
                        if (user.resumeUrl?.isNotEmpty == true)
                          Text("Resume: ${user.resumeUrl}"),
                        Text(
                          user.appliedAt != null
                              ? "Applied ${controller.timeAgo(user.appliedAt!)}"
                              : "Applied date not available",
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                    trailing: Icon(
                      user.isShortlisted == true
                          ? Icons.check_circle
                          : Icons.hourglass_empty,
                      color: user.isShortlisted == true ? Colors.green : Colors.grey,
                    ),
                  ),
                );
              },
            );
          },
        );
      }),
    );
  }
}
*/


// lib/employer/views/applied_users_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/applied_user_model.dart';
import '../viewmodel/applied_users_controller.dart';
import 'applied_users_details_view.dart';

class AppliedUsersView extends StatelessWidget {
  final List<AppliedUserModel> appliedUsers;

  const AppliedUsersView({super.key, required this.appliedUsers});

  Future<String?> _getEmployerId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("userId");
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppliedUsersController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Applied Users"),
        centerTitle: true,
      ),
      body: appliedUsers.isEmpty
          ? const Center(
        child: Text("No users have applied yet",
            style: TextStyle(fontSize: 16, color: Colors.grey)),
      )
          : FutureBuilder(
        future: _getEmployerId(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final employerId = snapshot.data;
          if (employerId == null || employerId.isEmpty) {
            return const Center(child: Text("Employer ID missing"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: appliedUsers.length,
            itemBuilder: (context, index) {
              final user = appliedUsers[index];
              final userName = user.userName ?? 'Unknown';
              final email = user.email ?? 'No email provided';

              return GestureDetector(
                onTap: () {
                  if (user.userId == null || user.userId!.isEmpty) {
                    Get.snackbar("Error", "Invalid user ID");
                    return;
                  }
                  if (user.jobId == null || user.jobId!.isEmpty) {
                    Get.snackbar("Error", "Job ID missing for user.");
                    return;
                  }

                  Get.to(() => AppliedUserDetailsView(
                    userId: user.userId!,
                    employerId: employerId,
                    jobId: user.jobId!,
                    userName: userName,
                    isShortlisted: user.isShortlisted ?? false,
                    chatId: user.chatId,
                  ));
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(userName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(email),
                        Text("Company: ${user.company ?? 'N/A'}"),
                        if (user.phone?.isNotEmpty == true)
                          Text("Phone: ${user.phone}"),
                        if (user.resumeUrl?.isNotEmpty == true)
                          Text("Resume: ${user.resumeUrl}"),
                        Text(
                          user.appliedAt != null
                              ? "Applied ${_timeAgo(user.appliedAt!)}"
                              : "Applied date not available",
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                    trailing: Icon(
                      user.isShortlisted == true ? Icons.check_circle : Icons.hourglass_empty,
                      color: user.isShortlisted == true ? Colors.green : Colors.grey,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _timeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inSeconds < 60) return "just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
    if (diff.inHours < 24) return "${diff.inHours} hours ago";
    if (diff.inDays < 7) return "${diff.inDays} days ago";
    if (diff.inDays < 30) {
      final weeks = (diff.inDays / 7).floor();
      return "$weeks week${weeks > 1 ? 's' : ''} ago";
    }
    return "${date.day}-${date.month}-${date.year}";
  }
}
