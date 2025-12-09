import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:new_learning_project/utils/color_constants.dart';
import 'package:new_learning_project/utils/widget_utils.dart';

import '../viewmodel/employer_add_job_viewmodel.dart';

class EmployerAddJobView extends StatelessWidget {
  final EmployerAddJobViewmodel hrController = Get.find<EmployerAddJobViewmodel>();

  EmployerAddJobView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
            () {
          return Scaffold(
            appBar: AppBar(title: const Text('Add Job')),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: hrController.titleController,
                    decoration: InputDecoration(
                      labelText: 'Job Title',
                      errorText: hrController.titleError.value.isEmpty
                          ? null
                          : hrController.titleError.value,
                      labelStyle: TextStyle(color: ColorConstants.blackColor),
                      floatingLabelStyle: TextStyle(
                          color: ColorConstants.blackColor),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: hrController.descriptionController,
                    decoration: InputDecoration(
                      labelText: 'Description',
                      errorText: hrController.descriptionError.value.isEmpty
                          ? null
                          : hrController.descriptionError.value,
                      labelStyle: TextStyle(color: ColorConstants.blackColor),
                      floatingLabelStyle: TextStyle(
                          color: ColorConstants.blackColor),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: hrController.experienceController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          decoration: InputDecoration(
                            labelText: 'Experience (in years)',
                            labelStyle: TextStyle(color: ColorConstants
                                .blackColor),
                            floatingLabelStyle: TextStyle(color: ColorConstants
                                .blackColor),
                            errorText: hrController.experienceError.value
                                .isEmpty
                                ? null
                                : hrController.experienceError.value,
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'years',
                        style: TextStyle(
                            color: ColorConstants.blackColor, fontSize: 16),
                      ),
                    ],
                  ),


                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: hrController.customSkillController,
                          decoration: InputDecoration(
                            labelText: 'Add Skill',
                            errorText: hrController.skillsError.value.isEmpty
                                ? null
                                : hrController.skillsError.value,
                            labelStyle: TextStyle(color: ColorConstants
                                .blackColor),
                            floatingLabelStyle: TextStyle(color: ColorConstants
                                .blackColor),
                            focusedBorder:  OutlineInputBorder(
                              borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                            ),
                            enabledBorder:  OutlineInputBorder(
                              borderSide: BorderSide(color: ColorConstants.darkGreyColor),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: hrController.addCustomSkill,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Column(
                    children: [
                      Wrap(
                        spacing: 8,
                        children: hrController.skillsController.allSkills.map((
                            skill,) {
                          final selected = hrController
                              .skillsController
                              .selectedSkills
                              .contains(skill);
                          return ChoiceChip(
                            label: Text(skill.toUpperCase()),
                            selected: selected,
                            onSelected: (_) {
                              hrController.skillsController
                                  .toggleSkillSelection(
                                skill,
                              );
                              hrController.validateForm();
                            },
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 20),
                      WidgetUtils.gradientAppButton(
                          buttonColor: hrController.isFormValid.value
                              ? ColorConstants.blue1
                              : ColorConstants.blackColor,
                          onPressed:
                            hrController.isFormValid.value
                                ? hrController.addJob
                                : (){},

                          buttonLabel: "Add Job",
                          enabled: true,
                          isLoading: false,
                          buttonLabelStyle: TextStyle(color: hrController
                              .isFormValid.value
                              ? ColorConstants.whiteColor
                              : ColorConstants.whiteColor,),
                          context: context),
                      // ElevatedButton(
                      //   onPressed: hrController.isFormValid.value
                      //       ? hrController.addJob
                      //       : null,
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: hrController.isFormValid.value
                      //         ? ColorConstants.blue1
                      //         : ColorConstants.whiteColor,
                      //   ),
                      //   child: Text(
                      //     'Add Job', style: TextStyle(color: hrController
                      //       .isFormValid.value
                      //       ? ColorConstants.whiteColor
                      //       : ColorConstants.whiteColor,),),
                      // ),
                    ],
                  )

                ],
              ),
            ),
          );
        }
    );
  }
}
