import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/utils/color_constants.dart';
import 'package:new_learning_project/utils/widget_utils.dart';

import '../viewmodel/bottom_navigation_bar_viewmodel.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});

  final UserBottomNavBarController navController = Get.put(UserBottomNavBarController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return WidgetUtils.rmiScaffold(
        showBottomNavigationBar: true,
        body: navController.pages[navController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          backgroundColor: ColorConstants.bottomNavBarColor,
          onTap: navController.changePage,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: TextStyle(
            color: ColorConstants.lightFontColor,
          ),
          unselectedItemColor: ColorConstants.lightFontColor,
          fixedColor: ColorConstants.lightFontColor,
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.dashboard,
                color: ColorConstants.lightFontColor,
              ),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.work,
                color: ColorConstants.lightFontColor,
              ),
              label: 'Jobs',
            ),

            BottomNavigationBarItem(
              icon: Icon(
                Icons.person,
                color: ColorConstants.lightFontColor,
              ),
              label: 'Profile',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.next_plan,
                color: ColorConstants.lightFontColor,
              ),
              label: 'Plans',
            ),
          ],
        ),
      );
    });
  }
}

/*import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodel/bottom_navigation_bar_viewmodel.dart';
import 'package:new_learning_project/utils/widget_utils.dart';

class BottomNavBar extends StatelessWidget {
  final NavigationController navController = Get.put(NavigationController());

  BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return WidgetUtils.rmiScaffold(
        showBottomNavigationBar: true,
        body: navController.pages[navController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          onTap: navController.changePage,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          items: navController.bottomNavItems,
        ),
      );
    });
  }
}*/
