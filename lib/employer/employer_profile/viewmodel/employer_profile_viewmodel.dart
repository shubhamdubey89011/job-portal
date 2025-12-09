import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/validators.dart';
import '../model/employer_profile_model.dart';

class EmployerProfileController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final companyNameController = TextEditingController();
  final designationController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final statusController = TextEditingController();

  var isLoading = false.obs;
  var employerId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeUserId();
    loadEmailFromPrefs();
  }

  Future<void> _initializeUserId() async {
    if (Get.arguments != null && Get.arguments['employerId'] != null) {
      employerId.value = Get.arguments['employerId'];
    } else {
      final prefs = await SharedPreferences.getInstance();
      employerId.value = prefs.getString('employerId') ?? '';
    }

    if (employerId.value.isNotEmpty) {
      _loadProfile();
    } else {
      print("No employerId found — cannot load profile");
    }
  }


  /// Load profile data if exists
  Future<void> _loadProfile() async {
    try {
      isLoading.value = true;

      if (employerId.value.isEmpty) {
        print(" employerId is empty — cannot load profile");
        return;
      }

      final doc = await _firestore.collection('employers').doc(employerId.value).get();

      if (doc.exists) {
        final data = doc.data()!;
        final profile = EmployerProfileModel.fromJson(data);

        fullNameController.text = profile.fullName;
        emailController.text = profile.email;
        companyNameController.text = profile.companyName;
        designationController.text = profile.designation;
        mobileNumberController.text = profile.mobileNumber;
        statusController.text = profile.status;

        print("Loaded employer profile for ${employerId.value}");
      } else {
        print("⚠No profile found for employerId: ${employerId.value}");
      }
    } catch (e) {
      print(" Error loading profile: $e");
      Get.snackbar('Error', 'Failed to load profile');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveProfile() async {
    // --- VALIDATIONS ---
    final fullNameError =
    Validator.validateFullName(fullNameController.text.trim());
    final companyNameError =
    Validator.validateCompanyName(companyNameController.text.trim());
    final designationError =
    Validator.validateDesignation(designationController.text.trim());
    final mobileError =
    Validator.validateMobileNumber(mobileNumberController.text.trim());

    // Show first error found
    if (fullNameError != null ||
        companyNameError != null ||
        designationError != null ||
        mobileError != null) {
      final errorMessage = fullNameError ??
          companyNameError ??
          designationError ??
          mobileError ??
          "Invalid input";

      Get.snackbar(
        "Error",
        errorMessage.toString(),   // ✅ FIX: ensures non-nullable String
      );
      return;
    }

    // Extra safety check for email & status
    if (emailController.text.trim().isEmpty ||
        statusController.text.trim().isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading.value = true;

    try {
      final employerProfile = EmployerProfileModel(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        companyName: companyNameController.text.trim(),
        designation: designationController.text.trim(),
        mobileNumber: mobileNumberController.text.trim(),
        status: statusController.text.trim(),
      );

      await _firestore.collection('employers').doc(employerId.value).set({
        ...employerProfile.toJson(),
        'employerId': employerId.value,
        'profileCompleted': true,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      Get.snackbar('Success', 'Profile saved successfully');
      Get.offAllNamed(PathName.employerBottomNavBar);

    } catch (e) {
      print("Error saving profile: $e");
      Get.snackbar('Error', 'Failed to save profile');
    } finally {
      isLoading.value = false;
    }
  }



  Future<void> loadEmailFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final storedEmail = prefs.getString('email') ?? '';
    emailController.text = storedEmail;
  }
}
