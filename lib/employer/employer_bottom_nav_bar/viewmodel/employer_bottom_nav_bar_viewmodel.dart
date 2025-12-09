import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/hr/views/hr_page.dart';
import '../../employer_add_job/views/employer_add_job_view.dart';
import '../../employer_dashboard/views/employer_dahboard_view.dart';
import '../../employer_posted_jobs/views/employer_posted_jobs.dart';
import '../../employer_profile/views/employer_profile_view.dart';


class EmployerBottomNavBarController extends GetxController {
  var currentIndex = 0.obs;

  final List<Widget> pages = [
    EmployerDashboardView(),
    MyPostedJobsView(),
    EmployerAddJobView(),
    EmployerProfileView(),
  ];

  void changePage(int index) {
    currentIndex.value = index;
  }
}
