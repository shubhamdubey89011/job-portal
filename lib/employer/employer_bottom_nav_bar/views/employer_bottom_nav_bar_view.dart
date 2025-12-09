import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/utils/color_constants.dart';
import 'package:new_learning_project/utils/widget_utils.dart';

import '../viewmodel/employer_bottom_nav_bar_viewmodel.dart';

class EmployerBottomNavBarView extends StatelessWidget {
  EmployerBottomNavBarView({super.key});

  final EmployerBottomNavBarController navController =
      Get.find<EmployerBottomNavBarController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return WidgetUtils.rmiScaffold(
        showBottomNavigationBar: true,
        body: navController.pages[navController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          backgroundColor: ColorConstants.newColor7,
          onTap: navController.changePage,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: ColorConstants.lightFontColor,
          unselectedItemColor: ColorConstants.lightFontColor,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: [
            BottomNavigationBarItem(
              icon: _buildNavItem(Icons.dashboard, 'Dashboard'),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: _buildNavItem(Icons.work, 'My Posted\nJobs'),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: _buildNavItem(Icons.add_box, 'Add Job\nPost'),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: _buildNavItem(Icons.person, 'Profile'),
              label: '',
            ),
          ],
        ),
      );
    });
  }

  Widget _buildNavItem(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            height: 1.1,
            color: ColorConstants.lightFontColor,
          ),
        ),
      ],
    );
  }
}
