import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:new_learning_project/employee_or_user/profile/model/user_profile_model.dart';
import 'package:new_learning_project/repository/profile_repo.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../bottom_navigation_bar/viewmodel/bottom_navigation_bar_viewmodel.dart';
import '../../../utils/string_constants.dart';
import '../../../utils/validators.dart';
import '../../dashboard/viewmodel/dashboard_controller.dart';

class ProfileController extends GetxController {
  final ProfileRepository _repository = ProfileRepository();

  var isLoading = false.obs;
  var userProfile = Rx<UserProfileModel?>(null);
  var selectedGender = ''.obs;
  var profileImagePath = ''.obs;
  var profileImageUrl = ''.obs;
  final ImagePicker _imagePicker = ImagePicker();
  var selectedJobRole = ''.obs;

  final List<String> jobRoles = ['Admin', 'Super Admin', 'Local Admin'];

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final dobController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();

  final qualificationController = TextEditingController();
  final specializationController = TextEditingController();
  final universityController = TextEditingController();
  final passingYearController = TextEditingController();
  final percentageController = TextEditingController();

  final experienceYearsController = TextEditingController();
  final lastCompanyController = TextEditingController();
  final designationController = TextEditingController();
  final skillsController = TextEditingController();

  final resumeUrl = ''.obs;

  var cityList = <String>[].obs;
  var cityData = <Map<String, dynamic>>[].obs;
  var selectedCity = ''.obs;

  List<AppliedJob> get appliedJobs => userProfile.value?.appliedJobs ?? [];

  @override
  void onInit() async {
    super.onInit();
    await loadCityJson();
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      Get.snackbar('Error', 'User not logged in');
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final data = doc.data();

      if (data == null) {
        print('New user — Firestore doc not found yet');
        return;
      }

      if ((data['profileCompleted'] ?? false) == true) {
        print('Existing user — loading full profile');
        await fetchUserProfile(user.uid);
      } else {
        print('New user — skipping fetchUserProfile()');
      }
    } catch (e) {
      print('Error in ProfileController.onInit(): $e');
    }
    loadEmailFromPrefs();
  }

  Future<void> fetchUserProfile(String userId) async {
    try {
      isLoading.value = true;
      final data = await _repository.getUserProfile(userId);
      final profile = UserProfileModel.fromJson(data);
      userProfile.value = profile;

      fullNameController.text = profile.fullName;
      emailController.text = profile.email;
      mobileController.text = profile.mobileNumber;
      dobController.text = profile.dob;
      cityController.text = profile.city;
      stateController.text = profile.state;
      countryController.text = profile.country;

      selectedCity.value = profile.city.trim();
      selectedGender.value = profile.gender;
      selectedJobRole.value = profile.jobRole;

      qualificationController.text = profile.education.qualification;
      specializationController.text = profile.education.specialization;
      universityController.text = profile.education.university;
      passingYearController.text = profile.education.passingYear.toString();
      percentageController.text = profile.education.percentage.toString();

      experienceYearsController.text = profile.experience.totalExperienceYears
          .toString();
      lastCompanyController.text = profile.experience.lastCompany;
      designationController.text = profile.experience.designation;
      skillsController.text = profile.experience.skills.join(', ');

      resumeUrl.value = profile.resumeUrl;
      profileImageUrl.value = profile.profileImageUrl;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createOrUpdateProfile(
    String userId, {
    bool navigateAfterSave = true,
  }) async {
    if (!validateAllFields()) return;
    isLoading.value = true;

    try {
      final education = Education(
        qualification: qualificationController.text.trim(),
        specialization: specializationController.text.trim(),
        university: universityController.text.trim(),
        passingYear: int.tryParse(passingYearController.text.trim()) ?? 0,
        percentage: double.tryParse(percentageController.text.trim()) ?? 0.0,
      );

      final experience = Experience(
        totalExperienceYears:
            int.tryParse(experienceYearsController.text.trim()) ?? 0,
        lastCompany: lastCompanyController.text.trim(),
        designation: designationController.text.trim(),
        skills: skillsController.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
      );

      final profileJson = {
        DBKeysConstants.userId: userId,
        DBKeysConstants.fullName: fullNameController.text.trim(),
        DBKeysConstants.email: emailController.text.trim(),
        DBKeysConstants.mobileNumber: mobileController.text.trim(),
        DBKeysConstants.gender: selectedGender.value.trim(),
        DBKeysConstants.dob: dobController.text.trim(),
        DBKeysConstants.city: cityController.text.trim(),
        DBKeysConstants.state: stateController.text.trim(),
        DBKeysConstants.country: countryController.text.trim(),
        DBKeysConstants.jobRole: selectedJobRole.value.trim(),
        DBKeysConstants.education: education.toJson(),
        DBKeysConstants.experience: experience.toJson(),
        DBKeysConstants.resumeUrl: resumeUrl.value,
        DBKeysConstants.profileImageUrl: profileImageUrl.value,
        'profileCompleted': true,
      };

      await _repository.createOrUpdateUserProfile(profileJson);

      await fetchUserProfile(userId);

      final dashboardController = Get.put(
        DashboardController(),
        permanent: true,
      );
      dashboardController.findMatchingJobs();

      Get.snackbar('Success', 'Profile saved successfully');

      await Get.offAllNamed(PathName.bottomNavBar);
      final navController = Get.put(UserBottomNavBarController());
      navController.changePage(0);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadEmailFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final storedEmail = prefs.getString('email') ?? '';
    emailController.text = storedEmail;
  }

  Future<void> loadCityJson() async {
    final jsonStr = await rootBundle.loadString('assets/json/cities.json');
    final List<dynamic> jsonList = jsonDecode(jsonStr);

    cityData.assignAll(jsonList.map((e) => Map<String, dynamic>.from(e)));
    cityList.assignAll(jsonList.map((e) => e["city"].toString()));
  }

  void onCitySelected(String cityName) {
    selectedCity.value = cityName;

    final match = cityData.firstWhereOrNull((item) => item["city"] == cityName);

    if (match != null) {
      stateController.text = match["state"] ?? "";
      countryController.text = match["country"] ?? "";
    }
  }

  bool validateAllFields() {
    final nameError = Validator.validateFullName(
      fullNameController.text.trim(),
    );
    if (nameError != null) {
      Get.snackbar('Error', nameError);
      return false;
    }

    final emailError = Validator.validateEmail(emailController.text.trim());
    if (emailError != null) {
      Get.snackbar('Error', emailError);
      return false;
    }

    final mobileError = Validator.validateMobileNumber(
      mobileController.text.trim(),
    );
    if (mobileError != null) {
      Get.snackbar('Error', mobileError);
      return false;
    }

    final designationError = Validator.validateDesignation(
      designationController.text.trim(),
    );
    if (designationError != null) {
      Get.snackbar('Error', designationError);
      return false;
    }

    if (dobController.text.trim().isEmpty) {
      Get.snackbar('Error', 'DOB cannot be empty');
      return false;
    }

    if (cityController.text.trim().isEmpty) {
      Get.snackbar('Error', 'City cannot be empty');
      return false;
    }

    if (stateController.text.trim().isEmpty) {
      Get.snackbar('Error', 'State cannot be empty');
      return false;
    }

    if (countryController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Country cannot be empty');
      return false;
    }

    return true;
  }
}
