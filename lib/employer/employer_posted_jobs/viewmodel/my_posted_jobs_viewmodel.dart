import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/my_posted_jobs_model.dart';

class MyPostedJobsController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String hrUserId = FirebaseAuth.instance.currentUser!.uid;

  RxList<MyPostedJobsModel> myJobs = <MyPostedJobsModel>[].obs;
  RxBool isLoading = true.obs;
  Stream<DocumentSnapshot<Map<String, dynamic>>>? _jobStream;

  @override
  void onInit() {
    super.onInit();
    listenToMyPostedJobs();
  }

  // ---------------------------------------------------------------------------
  // LISTENER FOR EMPLOYER JOBS
  // ---------------------------------------------------------------------------
  void listenToMyPostedJobs() {
    _jobStream = _firestore.collection('employers').doc(hrUserId).snapshots();

    _jobStream!.listen((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) {
        myJobs.clear();
        isLoading.value = false;
        return;
      }

      final data = snapshot.data()!;
      final jobList = data['my_posted_jobs'] ?? [];

      myJobs.value = jobList
          .map<MyPostedJobsModel>(
              (e) => MyPostedJobsModel.fromFirestore(Map<String, dynamic>.from(e)))
          .toList();

      myJobs.sort((a, b) {
        final aTime = a.createdAt ?? DateTime(0);
        final bTime = b.createdAt ?? DateTime(0);
        return bTime.compareTo(aTime);
      });

      isLoading.value = false;
    });
  }

  // ---------------------------------------------------------------------------
  // SHORTLIST USER (✔ RETURNS chatId)
  // ---------------------------------------------------------------------------
  Future<String?> shortlistUser({
    required String jobId,
    required String userId,
    required String employerId,
  }) async {
    try {
      Get.snackbar("Please wait", "Shortlisting user…");

      // Generate a unique chatId
      final String chatId = "${employerId}_$userId";

      // -------------------------------------------------------------------
      // 1. Update Jobs Collection
      // -------------------------------------------------------------------
      final jobRef = _firestore.collection("jobs").doc(jobId);
      final jobSnap = await jobRef.get();
      if (!jobSnap.exists) return null;

      List appliedUsers = jobSnap["appliedUsers"];

      appliedUsers = appliedUsers.map((u) {
        if (u["userId"] == userId) {
          u["isShortlisted"] = true;
          u["shortlistedAt"] = DateTime.now().toIso8601String();
          u["chatId"] = chatId;
        }
        return u;
      }).toList();

      await jobRef.update({"appliedUsers": appliedUsers});

      // -------------------------------------------------------------------
      // 2. Update Employer Copy in employers → my_posted_jobs
      // -------------------------------------------------------------------
      final employerRef = _firestore.collection("employers").doc(employerId);
      final employerSnap = await employerRef.get();

      List employerJobs = employerSnap["my_posted_jobs"];

      employerJobs = employerJobs.map((job) {
        if (job["jobId"] == jobId) {
          job["appliedUsers"] = appliedUsers;
        }
        return job;
      }).toList();

      await employerRef.update({"my_posted_jobs": employerJobs});

      // -------------------------------------------------------------------
      // 3. Create Chat Room
      // -------------------------------------------------------------------
      await _createChatRoom(
        chatId: chatId,
        userId: userId,
        employerId: employerId,
      );

      // -------------------------------------------------------------------
      // 4. Save to Local Storage (SharedPreferences)
      // -------------------------------------------------------------------
      await _saveChatLocally(chatId);

      Get.snackbar(
        "Success",
        "User shortlisted! Chat created.",
      );

      return chatId; // IMPORTANT
    } catch (e) {
      print("Shortlisting error: $e");
      Get.snackbar("Error", "Unable to shortlist user");
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // CREATE CHAT ROOM IN FIRESTORE
  // ---------------------------------------------------------------------------
  Future<void> _createChatRoom({
    required String chatId,
    required String userId,
    required String employerId,
  }) async {
    final chatRef = _firestore.collection("chats").doc(chatId);
    final exists = await chatRef.get();

    if (!exists.exists) {
      await chatRef.set({
        "chatId": chatId,
        "employerId": employerId,
        "userId": userId,
        "createdAt": DateTime.now().toIso8601String(),
        "lastMessage": "",
        "lastMessageTime": "",
      });
    }
  }

  // ---------------------------------------------------------------------------
  // SAVE chatId LOCALLY
  // ---------------------------------------------------------------------------
  Future<void> _saveChatLocally(String chatId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> chats = prefs.getStringList("local_chats") ?? [];

    if (!chats.contains(chatId)) {
      chats.add(chatId);
      await prefs.setStringList("local_chats", chats);
    }
  }
}
