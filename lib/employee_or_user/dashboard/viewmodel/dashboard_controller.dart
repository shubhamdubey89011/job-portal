import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/profile/viewmodel/profile_controller.dart';

import '../../../notification_services/send_notification_service.dart';
import '../../jobs_listing/model/jobs_model.dart';


class DashboardController extends GetxController {
  final ProfileController profileController = Get.find<ProfileController>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var allJobs = <Job>[].obs;
  var matchedJobs = <Job>[].obs;
  var filteredJobs = <Job>[].obs;
  var isLoading = false.obs;
  var searchQuery = ''.obs;

  StreamSubscription? _jobsSub;
  StreamSubscription? _userSub;

  @override
  void onInit() {
    super.onInit();
    _listenToJobs();
    _listenToUserAppliedJobs();

    ever(profileController.userProfile, (profile) {
      if (profile != null && allJobs.isNotEmpty) {
        findMatchingJobs();
      }
    });

    ever(searchQuery, (_) => filterJobs());
  }

  @override
  void onClose() {
    _jobsSub?.cancel();
    _userSub?.cancel();
    super.onClose();
  }

  bool get isProfileIncomplete {
    final profile = profileController.userProfile.value;
    if (profile == null) return true;

    return profile.fullName.isEmpty ||
        profile.email.isEmpty ||
        profile.mobileNumber.isEmpty ||
        profile.dob.isEmpty ||
        profile.gender.isEmpty ||
        profile.experience.skills.isEmpty;
  }


  void _listenToJobs() {
    isLoading.value = true;
    _jobsSub = _firestore
        .collection('jobs')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      final jobs = snapshot.docs.map((doc) {
        return Job.fromFirestore(doc.data(), doc.id);
      }).toList();

      allJobs.assignAll(jobs);
      _updateJobAppliedStatus();

      final profile = profileController.userProfile.value;
      if (profile != null && profile.experience.skills.isNotEmpty) {
        findMatchingJobs();
      }
      isLoading.value = false;
    });
  }


  void _listenToUserAppliedJobs() {
    final user = _auth.currentUser;
    if (user == null) return;

    _userSub = _firestore.collection('users').doc(user.uid).snapshots().listen((doc) {
      if (doc.exists) {
        final data = doc.data() ?? {};
        final List<dynamic> appliedJobs = data['appliedJobs'] ?? [];

        final appliedJobIds = appliedJobs.map((j) => j['jobId']).cast<String>().toList();

        for (var job in allJobs) {
          job.isApplied = appliedJobIds.contains(job.jobId);
        }

        allJobs.refresh();
        matchedJobs.refresh();
        filteredJobs.refresh();
      }
    });
  }

  void _updateJobAppliedStatus() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final userDoc = await _firestore.collection('users').doc(user.uid).get();
    if (!userDoc.exists) return;

    final appliedJobs = (userDoc.data()?['appliedJobs'] ?? []) as List<dynamic>;
    final appliedIds = appliedJobs.map((j) => j['jobId']).toList();

    for (var job in allJobs) {
      job.isApplied = appliedIds.contains(job.jobId);
    }

    allJobs.refresh();
    matchedJobs.refresh();
    filteredJobs.refresh();
  }

  Future<void> toggleApply(Job job) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final userRef = _firestore.collection('users').doc(user.uid);
    final userSnap = await userRef.get();
    if (!userSnap.exists) return;

    final userData = userSnap.data() ?? {};
    final userName = userData['fullName'] ?? 'Unknown User';
    final userCompany = userData['whereYouWork'] ?? 'N/A';
    final email = userData['email'] ?? 'N/A';
    final hrUserId = job.createdBy;

    final appliedAt = DateTime.now().toIso8601String();

    final userAppliedJobs = List<Map<String, dynamic>>.from(userData['appliedJobs'] ?? []);
    final existingIndex = userAppliedJobs.indexWhere((j) => j['jobId'] == job.jobId);

    if (existingIndex != -1) {
      userAppliedJobs.removeAt(existingIndex);
      job.isApplied = false;

      final employerRef = _firestore.collection('employers').doc(hrUserId);
      final employerSnap = await employerRef.get();
      if (employerSnap.exists) {
        final currentJobs = List<Map<String, dynamic>>.from(employerSnap['my_posted_jobs'] ?? []);
        final jobIndex = currentJobs.indexWhere((e) => e['jobId'] == job.jobId);
        if (jobIndex != -1) {
          final appliedUsers = List<Map<String, dynamic>>.from(currentJobs[jobIndex]['appliedUsers'] ?? []);
          appliedUsers.removeWhere((u) => u['userId'] == user.uid);
          currentJobs[jobIndex]['appliedUsers'] = appliedUsers;
          await employerRef.update({'my_posted_jobs': currentJobs});
        }
      }

    } else {
      userAppliedJobs.add({
        'jobId': job.jobId,
        'isApplied': true,
        'appliedAt': appliedAt,
        'email': email,
      });
      job.isApplied = true;
      final chatId = "${user.uid}_${job.jobId}_${hrUserId}";

      final chatRef = _firestore.collection("chats").doc(chatId);

      final existingChat = await chatRef.get();

      if (!existingChat.exists) {
        await chatRef.set({
          "chatId": chatId,
          "userId": user.uid,
          "employerId": hrUserId,
          "jobId": job.jobId,
          "jobTitle": job.title,
          "lastMessage": "",
          "lastTimestamp": FieldValue.serverTimestamp(),
        });
      }


      final employerRef = _firestore.collection('employers').doc(hrUserId);
      final employerSnap = await employerRef.get();

      if (employerSnap.exists) {
        final currentJobs = List<Map<String, dynamic>>.from(employerSnap['my_posted_jobs'] ?? []);
        final jobIndex = currentJobs.indexWhere((e) => e['jobId'] == job.jobId);
        if (jobIndex != -1) {
          final appliedUsers = List<Map<String, dynamic>>.from(currentJobs[jobIndex]['appliedUsers'] ?? []);
          appliedUsers.add({
            'userId': user.uid,
            'name': userName,
            'company': userCompany,
            'appliedAt': appliedAt,
            'email': email,
          });
          currentJobs[jobIndex]['appliedUsers'] = appliedUsers;
          await employerRef.update({'my_posted_jobs': currentJobs});
        }
      }

      await SendNotificationService.sendNotificationUsingApi(
        token: "HR_FCM_TOKEN_HERE",
        title: "New Job Application",
        body: "$userName applied to your job: ${job.title}",
        data: {
          "page": "MyPostedJobsView",
          "jobId": job.jobId,
        },
      );
    }

    await userRef.update({'appliedJobs': userAppliedJobs});

    allJobs.refresh();
    matchedJobs.refresh();
    filteredJobs.refresh();
  }


  void findMatchingJobs() {
    final profile = profileController.userProfile.value;
    if (profile == null || profile.experience.skills.isEmpty) {
      matchedJobs.clear();
      return;
    }

    final userSkills = profile.experience.skills.map((s) => s.trim().toLowerCase()).toList();

    final matched = allJobs.where((job) {
      final jobSkills = job.skills.map((s) => s.trim().toLowerCase()).toList();
      return jobSkills.any((skill) => userSkills.contains(skill));
    }).toList();

    matchedJobs.assignAll(matched);
    filteredJobs.assignAll(matched);
  }

  void filterJobs() {
    final query = searchQuery.value.toLowerCase();
    if (query.isEmpty) {
      filteredJobs.assignAll(matchedJobs);
    } else {
      filteredJobs.assignAll(
        matchedJobs.where((job) {
          return job.title.toLowerCase().contains(query) ||
              job.description.toLowerCase().contains(query) ||
              job.skills.any((s) => s.toLowerCase().contains(query));
        }).toList(),
      );
    }
  }
}


