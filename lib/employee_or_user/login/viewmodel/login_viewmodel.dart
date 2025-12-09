

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../../notification_services/notification_service.dart';
import '../../profile/viewmodel/profile_controller.dart';

class LoginController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var isLoading = false.obs;
  var emailError = ''.obs;
  var passwordError = ''.obs;
  var selectedRole = ''.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// Dialog to choose between User or Employer
  void showRoleSelectionDialog(BuildContext context, LoginController controller) {
    Get.defaultDialog(
      title: "Login As",
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      content: Column(
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.person),
            label: const Text("User"),
            onPressed: () {
              controller.selectedRole.value = "user";
              Get.back();
              controller.loginOrRegisterUser();
            },
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            icon: const Icon(Icons.business_center),
            label: const Text("Employer"),
            onPressed: () {
              controller.selectedRole.value = "employer";
              Get.back();
              controller.loginOrRegisterUser();
            },
          ),
        ],
      ),
    );
  }

  /// Handles login or registration logic
  Future<void> loginOrRegisterUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Please enter both email and password');
      return;
    }
    if (selectedRole.isEmpty) {
      Get.snackbar('Error', 'Please select a login role');
      return;
    }

    isLoading.value = true;

    try {
      UserCredential userCredential;
      bool isNewUser = false;

      try {
        userCredential = await _auth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          userCredential = await _auth.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
          isNewUser = true;
        } else {
          Get.snackbar('Error', 'Something went wrong while logging in.');
          isLoading.value = false;
          return;
        }
      }

      final user = userCredential.user;
      if (user == null) {
        Get.snackbar('Error', 'Invalid credentials.');
        isLoading.value = false;
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', user.uid);
      await prefs.setString('email', email);
      await prefs.setString('role', selectedRole.value);

      final token = await NotificationService().getDeviceToken();

      if (selectedRole.value == "user") {
        final userDoc = await _firestore.collection('users').doc(user.uid).get();

        if (isNewUser || !userDoc.exists) {
          await _firestore.collection('users').doc(user.uid).set({
            'userId': user.uid,
            'email': email,
            'token': token,
            'role': 'user',
            'createdAt': FieldValue.serverTimestamp(),
            'profileCompleted': false,
            // initialize empty fields for consistency
            'fullName': '',
            'mobileNumber': '',
            'gender': '',
            'dob': '',
            'city': '',
            'state': '',
            'country': '',
            'jobRole': '',
            'education': {
              'qualification': '',
              'specialization': '',
              'university': '',
              'passingYear': 0,
              'percentage': 0.0,
            },
            'experience': {
              'totalExperienceYears': 0,
              'lastCompany': '',
              'designation': '',
              'skills': [],
            },
            'resumeUrl': '',
            'profileImageUrl': '',
          }, SetOptions(merge: true));
        }

        Get.offAllNamed(PathName.bottomNavBar);
        isLoading.value = false;
        return;
      }


      if (selectedRole.value == "employer") {
        final profileSnapshot = await _firestore
            .collection('employers')
            .doc(user.uid)
            .get();

        // 🔥 Save SharedPreferences for employer BEFORE NAVIGATION
        await prefs.setString('userId', user.uid);
        await prefs.setString('email', email);
        await prefs.setString('role', 'employer');

        if (!profileSnapshot.exists) {
          Get.offAllNamed(
            PathName.employerProfileView,
            arguments: {'employerId': user.uid},
          );
        } else {
          final bool profileCompleted =
              profileSnapshot.data()?['profileCompleted'] ?? false;

          if (profileCompleted) {
            Get.offAllNamed(PathName.employerBottomNavBar);
          } else {
            Get.offAllNamed(
              PathName.employerProfileView,
              arguments: {'employerId': user.uid},
            );
          }
        }

        isLoading.value = false;
        return;
      }


      Get.snackbar('Success', 'Login successful!');
    } catch (e) {
      print("❌ Error during login: $e");
      Get.snackbar('Error', 'Something went wrong. Please try again.');
    }
  }

  Future<void> logout() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    final role = Get.find<ProfileController>().selectedJobRole.value;

    try {
      print("Logging out user: $userId with role: $role");

      if (role.isNotEmpty) {
        final validTopic = role.toLowerCase().replaceAll(
          RegExp(r'[^a-z0-9_-]'),
          '_',
        );
        await FirebaseMessaging.instance.unsubscribeFromTopic(validTopic);
        print("🧹 Unsubscribed from topic: $validTopic");
      }

      Get.deleteAll(force: true);

      await _auth.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      print("UserID after logout: $userId");

      Get.offAllNamed(PathName.login);
    } catch (e) {
      print("⚠️ Error during logout: $e");
      Get.snackbar('Error', 'Failed to logout. Try again.');
    }
  }
}
