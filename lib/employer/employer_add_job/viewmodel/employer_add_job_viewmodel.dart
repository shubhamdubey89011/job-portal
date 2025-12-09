import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/jobs_listing/viewmodel/skills_controller.dart';

import '../../../utils/string_constants.dart';

class EmployerAddJobViewmodel extends GetxController {
  final SkillsController skillsController = Get.put(SkillsController());

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final experienceController = TextEditingController();
  final customSkillController = TextEditingController();

  final RxString titleError = ''.obs;
  final RxString descriptionError = ''.obs;
  final RxString experienceError = ''.obs;
  final RxString skillsError = ''.obs;

  final RxBool isFormValid = false.obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String hrUserId = FirebaseAuth.instance.currentUser!.uid;

  @override
  void onInit() {
    super.onInit();

    titleController.addListener(() => validateField('title'));
    descriptionController.addListener(() => validateField('description'));
    experienceController.addListener(() => validateField('experience'));

    skillsController.selectedSkills.listen((_) => validateField('skills'));

    skillsController.selectedSkills.listen((_) {
      customSkillController.text = skillsController.selectedSkills.join(', ');
      customSkillController.selection = TextSelection.fromPosition(
        TextPosition(offset: customSkillController.text.length),
      );
    });
  }

  void validateField(String field) {
    switch (field) {
      case 'title':
        if (titleController.text.trim().isEmpty) {
          titleError.value = 'Job title is required';
        } else if (titleController.text.length < 5) {
          titleError.value = 'Job title must be at least 5 characters';
        } else {
          titleError.value = '';
        }
        break;

      case 'description':
        if (descriptionController.text.trim().isEmpty) {
          descriptionError.value = 'Description is required';
        } else if (descriptionController.text.length < 10) {
          descriptionError.value = 'Description must be at least 10 characters';
        } else {
          descriptionError.value = '';
        }
        break;

      case 'experience':
        if (experienceController.text.trim().isEmpty) {
          experienceError.value = 'Experience is required';
        } else if (!RegExp(r'^[0-9]+$').hasMatch(experienceController.text.trim())) {
          experienceError.value = 'Enter valid experience (e.g. 2)';
        } else {
          experienceError.value = '';
        }
        break;

      case 'skills':
        if (skillsController.selectedSkills.isEmpty) {
          skillsError.value = 'At least one skill is required';
        } else {
          skillsError.value = '';
        }
        break;
    }

    validateForm();
  }

  void onExperienceEditingComplete() {
    String text = experienceController.text.trim();
    if (text.isNotEmpty && !text.endsWith("years")) {
      text = "$text years";
      experienceController.text = text;
    }
    validateForm();
  }

  void validateForm() {
    isFormValid.value =
        titleError.value.isEmpty &&
            descriptionError.value.isEmpty &&
            experienceError.value.isEmpty &&
            skillsError.value.isEmpty &&
            titleController.text.trim().isNotEmpty &&
            descriptionController.text.trim().isNotEmpty &&
            experienceController.text.trim().isNotEmpty;
  }

  void addCustomSkill() {
    final skill = customSkillController.text.trim();
    if (skill.isNotEmpty) {
      skillsController.addCustomSkill(skill);
      customSkillController.clear();
      validateField('skills');
    }
  }

  /// --------------------------------------------------------------
  /// ADD JOB TO FIRESTORE + SAVE JOB ID TO EMPLOYER PROFILE
  /// --------------------------------------------------------------
  Future<void> addJob() async {
    validateField('title');
    validateField('description');
    validateField('experience');
    validateField('skills');

    if (!isFormValid.value) return;

    String experienceText = experienceController.text.trim();
    if (!experienceText.endsWith('years')) {
      experienceText = '$experienceText years';
    }

    try {
      // ---------------------------------------------
      // 1. Create job entry in "jobs" collection
      // ---------------------------------------------
      final jobData = {
        DBKeysConstants.title: titleController.text.trim(),
        DBKeysConstants.description: descriptionController.text.trim(),
        DBKeysConstants.employerExperience: experienceText,
        DBKeysConstants.skills: skillsController.selectedSkills.toList(),
        DBKeysConstants.createdBy: hrUserId,
        DBKeysConstants.createdAt: FieldValue.serverTimestamp(),
      };

      final jobRef = await _firestore
          .collection(DBKeysConstants.jobsCollection)
          .add(jobData);

      final String jobId = jobRef.id;

      // ---------------------------------------------
      // 2. Update Firestore job doc to include jobId
      // ---------------------------------------------
      await jobRef.update({
        DBKeysConstants.jobId: jobId,
      });

      // ---------------------------------------------
      // 3. Add job inside Employer → my_posted_jobs
      // ---------------------------------------------
      final employerJobData = {
        DBKeysConstants.jobId: jobId,
        DBKeysConstants.title: titleController.text.trim(),
        DBKeysConstants.description: descriptionController.text.trim(),
        DBKeysConstants.employerExperience: experienceText,
        DBKeysConstants.skills: skillsController.selectedSkills.toList(),
        DBKeysConstants.createdBy: hrUserId,
        DBKeysConstants.createdAt: DateTime.now().toIso8601String(),
      };

      await _firestore
          .collection(DBKeysConstants.employersCollection)
          .doc(hrUserId)
          .set({
        DBKeysConstants.my_posted_jobs:
        FieldValue.arrayUnion([employerJobData]),
      }, SetOptions(merge: true));

      // ---------------------------------------------
      // 4. Success Snackbar
      // ---------------------------------------------
      Get.snackbar(
        'Success',
        'Job added successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade600,
        colorText: Colors.white,
      );

      clearFields();
    } catch (e) {
      print("Error adding job: $e");
      Get.snackbar(
        'Error',
        'Failed to add job. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
      );
    }
  }

  void clearFields() {
    titleController.clear();
    descriptionController.clear();
    experienceController.clear();
    customSkillController.clear();

    skillsController.selectedSkills.clear();
    skillsController.update();

    titleError.value = '';
    descriptionError.value = '';
    experienceError.value = '';
    skillsError.value = '';
  }
}
