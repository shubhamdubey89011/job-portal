import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/jobs_listing/viewmodel/skills_controller.dart';
import 'package:new_learning_project/routing/route_constants.dart';

class HRController extends GetxController {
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
        } else if (titleController.text.length < 10) {
          titleError.value = 'Job title must be at least 10 characters';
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
        } else if (!RegExp(
          r'^[0-9]+$',
        ).hasMatch(experienceController.text.trim())) {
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
    final text = experienceController.text.trim();
    if (text.isNotEmpty && !text.endsWith("years")) {
      experienceController.text = "$text years";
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

    final jobData = {
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'experience': experienceText,
      'skills': skillsController.selectedSkills.toList(),
      'createdBy': hrUserId,
      'createdAt': DateTime.now(),
    };

    await _firestore.collection('jobs').add(jobData);

    Get.snackbar(
      'Success',
      'Job added successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
    );
    clearFields();

  }

  void clearFields() {
    titleController.clear();
    descriptionController.clear();
    experienceController.clear();
    customSkillController.clear();

    titleError.value = '';
    descriptionError.value = '';
    experienceError.value = '';
  }
}
