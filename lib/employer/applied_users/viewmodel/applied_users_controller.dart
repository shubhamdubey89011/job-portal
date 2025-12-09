/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/applied_user_model.dart';

class AppliedUsersController extends GetxController {
  /// The list passed from parent (constructed from employers.my_posted_jobs appliedUsers array).
  final List<AppliedUserModel> initialApplied;

  AppliedUsersController(this.initialApplied);

  /// Observable list used by views
  final appliedUsers = <AppliedUserModel>[].obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    // Initialize local observable with a defensive copy
    appliedUsers.assignAll(initialApplied.map((e) => e).toList());
    // Enrich (fetch user profile) where details are missing
    _enrichAppliedUsers();
  }

  /// Enrich appliedUsers list: fetch name/phone/email from 'users' collection if missing.
  Future<void> _enrichAppliedUsers() async {
    try {
      final toFetch = appliedUsers.where((u) =>
      (u.userName == null || u.userName!.isEmpty) ||
          (u.email == null || u.email!.isEmpty) ||
          (u.phone == null || u.phone!.isEmpty)).toList();

      if (toFetch.isEmpty) return;

      // fetch each user's profile and update locally
      for (int i = 0; i < appliedUsers.length; i++) {
        final u = appliedUsers[i];
        if (u.userId == null || u.userId!.isEmpty) continue;

        // only fetch if we are missing display fields
        if ((u.userName?.isNotEmpty ?? false) &&
            (u.email?.isNotEmpty ?? false) &&
            (u.phone?.isNotEmpty ?? false)) {
          continue;
        }

        final doc =
        await _firestore.collection('users').doc(u.userId!).get();

        if (!doc.exists || doc.data() == null) continue;
        final data = doc.data()!;

        final updated = u.copyWith(
          userName: (data['name']?.toString() ?? u.userName),
          email: (data['email']?.toString() ?? u.email),
          phone: (data['phone']?.toString() ?? u.phone),
          resumeUrl: (data['resumeUrl']?.toString() ?? u.resumeUrl),
          company: (data['company']?.toString() ?? u.company),
        );

        appliedUsers[i] = updated;
      }
    } catch (e) {
      print("Error enriching applied users: $e");
    }
  }

  /// Human-friendly time ago
  String timeAgo(DateTime date) {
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

    return DateFormat('dd MMM yyyy').format(date);
  }

  String getUserName(AppliedUserModel user) =>
      user.userName?.isNotEmpty == true ? user.userName! : 'Unknown';

  String getEmail(AppliedUserModel user) =>
      user.email?.isNotEmpty == true ? user.email! : 'No email provided';

  /// Shortlist user: updates job.appliedUsers in-place, updates employer.my_posted_jobs,
  /// creates chat meta, saves chat locally, updates local list and returns chatId.
  Future<String?> shortlistUser({
    required String jobId,
    required String userId,
    required String employerId,
  }) async {
    try {
      final chatId = "${employerId}_$userId";
      final jobRef = _firestore.collection("jobs").doc(jobId);
      final employerRef =
      _firestore.collection("employers").doc(employerId);

      final jobSnap = await jobRef.get();
      if (!jobSnap.exists || jobSnap.data() == null) {
        Get.snackbar("Error", "Job not found");
        return null;
      }

      final jobData = jobSnap.data()!;
      final List<dynamic> appliedRaw = List<dynamic>.from(jobData['appliedUsers'] ?? []);

      // update appliedRaw in-place by matching userId
      var found = false;
      for (int i = 0; i < appliedRaw.length; i++) {
        final item = appliedRaw[i];
        if (item is Map<String, dynamic> && (item['userId']?.toString() == userId)) {
          // update fields
          final updated = Map<String, dynamic>.from(item);
          updated['isShortlisted'] = true;
          updated['shortlistedAt'] = DateTime.now().toIso8601String();
          updated['chatId'] = chatId;
          appliedRaw[i] = updated;
          found = true;
          break;
        }
      }

      if (!found) {
        // If the user entry is not found, append a new entry (safe fallback)
        appliedRaw.add({
          "userId": userId,
          "isShortlisted": true,
          "shortlistedAt": DateTime.now().toIso8601String(),
          "chatId": chatId,
        });
      }

      // save updated appliedUsers back to job doc
      await jobRef.update({"appliedUsers": appliedRaw});

      // update the employer's my_posted_jobs copy (if exists)
      final employerSnap = await employerRef.get();
      if (employerSnap.exists && employerSnap.data() != null) {
        final empData = employerSnap.data()!;
        final List<dynamic> myJobs = List<dynamic>.from(empData['my_posted_jobs'] ?? []);

        for (int j = 0; j < myJobs.length; j++) {
          final jobItem = myJobs[j];
          if (jobItem is Map<String, dynamic> &&
              (jobItem['jobId']?.toString() == jobId)) {
            // ensure appliedUsers in the employer copy is updated
            jobItem['appliedUsers'] = appliedRaw;
            myJobs[j] = jobItem;
            break;
          }
        }

        await employerRef.update({"my_posted_jobs": myJobs});
      }

      // Create chat metadata (if not exists)
      final chatRef = _firestore.collection("chats").doc(chatId);
      final chatSnap = await chatRef.get();
      if (!chatSnap.exists) {
        await chatRef.set({
          "chatId": chatId,
          "participants": [employerId, userId],
          "createdAt": FieldValue.serverTimestamp(),
          "lastMessage": "",
          "lastMessageTime": FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      // persist chat locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("chat_$chatId", chatId);

      // Update local observable list so UI reacts immediately.
      for (int i = 0; i < appliedUsers.length; i++) {
        if (appliedUsers[i].userId == userId) {
          appliedUsers[i] = appliedUsers[i].copyWith(
            isShortlisted: true,
            chatId: chatId,
            shortlistedAt: DateTime.now(),
          );
          break;
        }
      }

      return chatId;
    } catch (e, st) {
      print("Shortlisting error: $e\n$st");
      Get.snackbar("Error", "Unable to shortlist user");
      return null;
    }
  }
}
*/


// lib/employer/viewmodel/applied_users_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../messaging/services/chat_services.dart';


class AppliedUsersController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ChatService _chatService = ChatService();

  /// Shortlist user: sets isShortlisted true inside the job.appliedUsers array,
  /// creates chat doc and returns chatId.
  Future<String?> shortlistUser({
    required String employerId,
    required String userId,
    required String jobId,
  }) async {
    try {
      final chatId = ChatService.buildChatId(employerId, userId, jobId);

      // Update Firestore shortlist field
      await FirebaseFirestore.instance
          .collection('jobs')
          .doc(jobId)
          .collection('applied_users')
          .doc(userId)
          .update({'isShortlisted': true, 'chatId': chatId});

      // Create chat document if not exists
      await ChatService().createChatIfNotExists(
        employerId: employerId,
        userId: userId,
        jobId: jobId,
      );

      return chatId; // VERY IMPORTANT
    } catch (e) {
      print("Shortlist error: $e");
      return null;
    }
  }

}
