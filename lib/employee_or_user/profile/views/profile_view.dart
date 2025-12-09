/*
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/profile/viewmodel/profile_controller.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import 'package:new_learning_project/utils/color_constants.dart';
import 'package:new_learning_project/utils/validators.dart';

import '../../../utils/widget_utils.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    return WidgetUtils.rmiScaffold(
      appbar: AppBar(
        leading: BackButton(
          onPressed: () => Get.offAllNamed(PathName.bottomNavBar),
        ),
        title: const Text('Create Profile'),
        backgroundColor: ColorConstants.transparent,
      ),
      body: Obx(() {
        if (profileController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _sectionTitle("Personal Information"),
                const SizedBox(height: 10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  labelText: "Full Name",
                  controller: profileController.fullNameController,
                  prefixIcon: Icon(Icons.person),
                  textCapitalization:
                  TextCapitalization.words,
                ),

                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  floatingLabelStyle: TextStyle(
                    color: ColorConstants.darkGreyColor,
                  ),
                  context: context,
                  controller: profileController.emailController,
                  keyboardType: TextInputType.emailAddress,
                  labelText: "Email",
                  labelStyle: TextStyle(color: ColorConstants.darkGreyColor),
                  hintText: "Enter your email",
                  hintStyle: TextStyle(color: ColorConstants.darkGreyColor),
                  prefixIcon: Icon(
                    Icons.email,
                    color: ColorConstants.darkGreyColor,
                  ),
                  enabled: false,
                  onChanged: (value) {},
                ),
                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  labelText: "Mobile Number",
                  controller: profileController.mobileController,
                  prefixIcon: Icon(Icons.phone),
                  inputFormatter:
                      CustomTextInputFormatter.mobileNumberInputFormatter(),
                  keyboardType: TextInputType.phone,
                ),
                WidgetUtils.verticalSpacing(20),
                _sectionTitle("Gender"),

                Obx(
                  () => Row(
                    children: [
                      Flexible(
                        child: RadioListTile<String>(
                          title: Text(
                            "Male",
                            style: TextStyle(
                              color: ColorConstants.darkGreyColor,
                            ),
                          ),
                          value: "Male",
                          groupValue: profileController.selectedGender.value,
                          activeColor: Colors.deepPurple,
                          onChanged: (value) =>
                              profileController.selectedGender.value = value!,
                        ),
                      ),
                      Flexible(
                        child: RadioListTile<String>(
                          title: Text(
                            "Female",
                            style: TextStyle(
                              color: ColorConstants.darkGreyColor,
                            ),
                          ),
                          value: "Female",
                          groupValue: profileController.selectedGender.value,
                          activeColor: Colors.deepPurple,
                          onChanged: (value) =>
                              profileController.selectedGender.value = value!,
                        ),
                      ),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2000),
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.light(
                              primary: Colors.deepPurple,
                              onPrimary: Colors.white,
                              onSurface: Colors.black,
                            ),
                            dialogBackgroundColor: Colors.white,
                          ),
                          child: child!,
                        );
                      },
                    );

                    if (pickedDate != null) {
                      profileController.dobController.text =
                          "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                    }
                  },
                  child: AbsorbPointer(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: TextFormField(
                        controller: profileController.dobController,
                        style: TextStyle(
                          color: ColorConstants.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          labelText: "Date of Birth",
                          labelStyle: TextStyle(
                            color: ColorConstants.darkGreyColor,
                          ),
                          prefixIcon: const Icon(
                            Icons.calendar_month,
                            color: ColorConstants.darkGreyColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                WidgetUtils.verticalSpacing(5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => DropdownSearch<String>(
                        items: (String? filter, _) {
                          final list = profileController.cityList.toList();
                          if (filter == null || filter.trim().isEmpty)
                            return list;
                          final q = filter.toLowerCase();
                          return list
                              .where((c) => c.toLowerCase().contains(q))
                              .toList();
                        },

                        selectedItem:
                            profileController.selectedCity.value.isEmpty
                            ? null
                            : profileController.selectedCity.value,

                        popupProps: PopupProps.menu(
                          showSearchBox: true,
                          searchFieldProps: TextFieldProps(
                            decoration: InputDecoration(
                              hintText: 'Search city...',
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          fit: FlexFit.loose,
                          constraints: const BoxConstraints(maxHeight: 300),
                        ),

                        decoratorProps: DropDownDecoratorProps(
                          decoration: InputDecoration(
                            labelText: "City",
                            prefixIcon: const Icon(Icons.location_city),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        onChanged: (value) {
                          if (value != null) {
                            profileController.cityController.text = value;
                            profileController.onCitySelected(value);
                          }
                        },

                        validator: (value) => (value == null || value.isEmpty)
                            ? 'Select city'
                            : null,
                      ),
                    ),

                    WidgetUtils.verticalSpacing(10),
                    WidgetUtils.appTextField(
                      context: context,
                      onChanged: (value) {},
                      controller: profileController.stateController,
                      enabled: false,
                      labelText: "State",
                      prefixIcon: Icon(Icons.map),
                    ),
                    WidgetUtils.verticalSpacing(10),
                    WidgetUtils.appTextField(
                      context: context,
                      onChanged: (value) {},
                      controller: profileController.countryController,
                      enabled: false,
                      labelText: "Country",
                      prefixIcon: Icon(Icons.public),
                    ),
                  ],
                ),

                WidgetUtils.verticalSpacing(20),
                _sectionTitle("Education Details"),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.school),
                  controller: profileController.qualificationController,
                  labelText: "Qualification",
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.book),
                  controller: profileController.specializationController,
                  labelText: "Specialization",
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.account_balance),
                  controller: profileController.universityController,
                  labelText: "University",
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.calendar_today),
                  controller: profileController.passingYearController,
                  labelText: "Passing Year",
                  keyboardType: TextInputType.number,
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.percent),
                  controller: profileController.percentageController,
                  labelText: "Percentage",
                  keyboardType: TextInputType.number,
                ),
                WidgetUtils.verticalSpacing(20),
                _sectionTitle("Experience Details"),
                WidgetUtils.verticalSpacing(20),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.timelapse),
                  controller: profileController.experienceYearsController,
                  labelText: "Total Experience (Years)",
                  keyboardType: TextInputType.number,
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.business),
                  controller: profileController.lastCompanyController,
                  labelText: "Last Company",
                  keyboardType: TextInputType.number,
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.badge),
                  controller: profileController.designationController,
                  labelText: "Designation",
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.code),
                  controller: profileController.skillsController,
                  labelText: "Skills (comma separated)",
                ),
                WidgetUtils.verticalSpacing(20),
                Obx(
                  () => DropdownButtonFormField<String>(
                    value: profileController.selectedJobRole.value.isEmpty
                        ? null
                        : profileController.selectedJobRole.value,
                    decoration: InputDecoration(
                      labelText: 'Job Role',
                      fillColor: ColorConstants.transparent,
                      labelStyle: TextStyle(
                        color: ColorConstants.darkGreyColor,
                      ),
                      border: OutlineInputBorder(),
                    ),
                    items: profileController.jobRoles.map((role) {
                      return DropdownMenuItem(
                        value: role,
                        child: Text(
                          role,
                          style: TextStyle(color: ColorConstants.blackColor),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        profileController.selectedJobRole.value = value;
                      }
                    },
                  ),
                ),

                WidgetUtils.verticalSpacing(25),
                Center(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.save, color: Colors.white),
                    label: const Text(
                      'Save Profile',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final userId = FirebaseAuth.instance.currentUser?.uid;
                        if (userId != null) {
                          await profileController.createOrUpdateProfile(userId);
                        } else {
                          Get.snackbar('Error', 'User not logged in');
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: ColorConstants.darkGreyColor,
      ),
    );
  }
}
*/

import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/profile/viewmodel/profile_controller.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import 'package:new_learning_project/utils/color_constants.dart';
import 'package:new_learning_project/utils/validators.dart';

import '../../../utils/widget_utils.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    return WidgetUtils.rmiScaffold(
      appbar: AppBar(
        leading: BackButton(
          onPressed: () => Get.offAllNamed(PathName.bottomNavBar),
        ),
        title: const Text('Create Profile'),
        backgroundColor: ColorConstants.transparent,
      ),

      body: Obx(() {
        if (profileController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _sectionTitle("Personal Information"),
                const SizedBox(height: 10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  labelText: "Full Name",
                  controller: profileController.fullNameController,
                  prefixIcon: Icon(Icons.person),
                  textCapitalization: TextCapitalization.words,
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  floatingLabelStyle: TextStyle(
                    color: ColorConstants.darkGreyColor,
                  ),
                  context: context,
                  controller: profileController.emailController,
                  keyboardType: TextInputType.emailAddress,
                  labelText: "Email",
                  labelStyle: TextStyle(color: ColorConstants.darkGreyColor),
                  hintText: "Enter your email",
                  hintStyle: TextStyle(color: ColorConstants.darkGreyColor),
                  prefixIcon: Icon(
                    Icons.email,
                    color: ColorConstants.darkGreyColor,
                  ),
                  enabled: false,
                  onChanged: (value) {},
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  labelText: "Mobile Number",
                  controller: profileController.mobileController,
                  prefixIcon: Icon(Icons.phone),
                  inputFormatter:
                      CustomTextInputFormatter.mobileNumberInputFormatter(),
                  keyboardType: TextInputType.phone,
                ),

                WidgetUtils.verticalSpacing(20),
                _sectionTitle("Gender"),

                Row(
                  children: [
                    Flexible(
                      child: RadioListTile<String>(
                        title: Text(
                          "Male",
                          style: TextStyle(color: ColorConstants.darkGreyColor),
                        ),
                        value: "Male",
                        groupValue: profileController.selectedGender.value,
                        activeColor: Colors.deepPurple,
                        onChanged: (value) =>
                            profileController.selectedGender.value = value!,
                      ),
                    ),
                    Flexible(
                      child: RadioListTile<String>(
                        title: Text(
                          "Female",
                          style: TextStyle(color: ColorConstants.darkGreyColor),
                        ),
                        value: "Female",
                        groupValue: profileController.selectedGender.value,
                        activeColor: Colors.deepPurple,
                        onChanged: (value) =>
                            profileController.selectedGender.value = value!,
                      ),
                    ),
                  ],
                ),

                GestureDetector(
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2000),
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                    );

                    if (pickedDate != null) {
                      profileController.dobController.text =
                          "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                    }
                  },
                  child: AbsorbPointer(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: TextFormField(
                        controller: profileController.dobController,
                        style: TextStyle(
                          color: ColorConstants.darkGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          labelText: "Date of Birth",
                          labelStyle: TextStyle(
                            color: ColorConstants.darkGreyColor,
                          ),
                          prefixIcon: const Icon(
                            Icons.calendar_month,
                            color: ColorConstants.darkGreyColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                WidgetUtils.verticalSpacing(5),

                DropdownSearch<String>(
                  items: (String? filter, _) {
                    final list = profileController.cityList.toList();
                    if (filter == null || filter.trim().isEmpty) return list;
                    final q = filter.toLowerCase();
                    return list
                        .where((c) => c.toLowerCase().contains(q))
                        .toList();
                  },

                  selectedItem: profileController.selectedCity.value.isEmpty
                      ? null
                      : profileController.selectedCity.value,

                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        hintText: 'Search city...',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    fit: FlexFit.loose,
                    constraints: const BoxConstraints(maxHeight: 300),
                  ),

                  decoratorProps: DropDownDecoratorProps(
                    decoration: InputDecoration(
                      labelText: "City",
                      prefixIcon: const Icon(Icons.location_city),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  onChanged: (value) {
                    if (value != null) {
                      profileController.cityController.text = value;
                      profileController.onCitySelected(value);
                    }
                  },

                  validator: (value) =>
                      (value == null || value.isEmpty) ? 'Select city' : null,
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  controller: profileController.stateController,
                  enabled: false,
                  labelText: "State",
                  prefixIcon: Icon(Icons.map),
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  controller: profileController.countryController,
                  enabled: false,
                  labelText: "Country",
                  prefixIcon: Icon(Icons.public),
                ),

                WidgetUtils.verticalSpacing(20),
                _sectionTitle("Education Details"),
                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.school),
                  controller: profileController.qualificationController,
                  labelText: "Qualification",
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.book),
                  controller: profileController.specializationController,
                  labelText: "Specialization",
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.account_balance),
                  controller: profileController.universityController,
                  labelText: "University",
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.calendar_today),
                  controller: profileController.passingYearController,
                  labelText: "Passing Year",
                  keyboardType: TextInputType.number,
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.percent),
                  controller: profileController.percentageController,
                  labelText: "Percentage",
                  keyboardType: TextInputType.number,
                ),

                WidgetUtils.verticalSpacing(20),
                _sectionTitle("Experience Details"),
                WidgetUtils.verticalSpacing(20),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.timelapse),
                  controller: profileController.experienceYearsController,
                  labelText: "Total Experience (Years)",
                  keyboardType: TextInputType.number,
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.business),
                  controller: profileController.lastCompanyController,
                  labelText: "Last Company",
                  keyboardType: TextInputType.text,
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.badge),
                  controller: profileController.designationController,
                  labelText: "Designation",
                ),

                WidgetUtils.verticalSpacing(10),

                WidgetUtils.appTextField(
                  context: context,
                  onChanged: (value) {},
                  prefixIcon: Icon(Icons.code),
                  controller: profileController.skillsController,
                  labelText: "Skills (comma separated)",
                ),

                WidgetUtils.verticalSpacing(20),

                DropdownButtonFormField<String>(
                  value: profileController.selectedJobRole.value.isEmpty
                      ? null
                      : profileController.selectedJobRole.value,
                  decoration: InputDecoration(
                    labelText: 'Job Role',
                    fillColor: ColorConstants.transparent,
                    labelStyle: TextStyle(color: ColorConstants.darkGreyColor),
                    border: OutlineInputBorder(),
                  ),
                  items: profileController.jobRoles.map((role) {
                    return DropdownMenuItem(
                      value: role,
                      child: Text(
                        role,
                        style: TextStyle(color: ColorConstants.blackColor),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      profileController.selectedJobRole.value = value;
                    }
                  },
                ),

                WidgetUtils.verticalSpacing(25),

                Center(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.save, color: Colors.white),
                    label: const Text(
                      'Save Profile',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final userId = FirebaseAuth.instance.currentUser?.uid;
                        if (userId != null) {
                          await profileController.createOrUpdateProfile(userId);
                        } else {
                          Get.snackbar('Error', 'User not logged in');
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: ColorConstants.darkGreyColor,
      ),
    );
  }
}
