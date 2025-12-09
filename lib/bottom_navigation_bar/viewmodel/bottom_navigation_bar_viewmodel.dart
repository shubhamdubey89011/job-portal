import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/dashboard/views/dasboard_view.dart';
import 'package:new_learning_project/employee_or_user/profile/views/profile_view.dart';
import 'package:new_learning_project/employee_or_user/subscription/views/user_subscription_view.dart';

import '../../employee_or_user/jobs_listing/views/jobs_list.dart';

class UserBottomNavBarController extends GetxController {
  var currentIndex = 0.obs;

  final List<Widget> pages = [
    DashBoardView(),
    JobsView(),
    ProfileView(),
    SubscriptionView(),
  ];

  void changePage(int index) {
    currentIndex.value = index;
  }
}
