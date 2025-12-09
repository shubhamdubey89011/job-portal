import 'package:get/get.dart';
import 'package:new_learning_project/bottom_navigation_bar/views/bottom_navigation_bar_view.dart';
import 'package:new_learning_project/employer/employer_bottom_nav_bar/views/employer_bottom_nav_bar_view.dart';
import 'package:new_learning_project/employer/employer_profile/views/employer_profile_view.dart';
import 'package:new_learning_project/employee_or_user/dashboard/views/dasboard_view.dart';
import 'package:new_learning_project/employee_or_user/profile/views/profile_view.dart';
import 'package:new_learning_project/employee_or_user/splash_screen/views/splash_screen_view.dart';
import 'package:new_learning_project/payment/views/payment_view.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import '../employer/employer_dashboard/views/employer_dahboard_view.dart';
import '../employee_or_user/login/views/login_view.dart';

class AppRoutes{
  static appRoutes() =>[
    GetPage(
      name: PathName.splash,
      page: () => SplashView(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 250),
    ),
    GetPage(
      name: PathName.login,
      page: () => LoginView(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 250),
    ),
    GetPage(
        name: PathName.dashboard,
        page: () =>  DashBoardView(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: const Duration(microseconds: 250)),
    GetPage(
      name: PathName.profile,
      page: () => ProfileView(),
    ),
    GetPage(
      name: PathName.bottomNavBar,
      page: () => BottomNavBar(),
    ),
    GetPage(
      name: PathName.employerBottomNavBar,
      page: () => EmployerBottomNavBarView(),
    ),
    GetPage(
      name: PathName.employerDashboard,
      page: () =>  EmployerDashboardView(),
    ),
    GetPage(
      name: PathName.employerProfileView,
      page: () =>  EmployerProfileView(),
    ),
    GetPage(
      name: PathName.paymentView,
      page: () =>  PaymentView(),
    ),

  ];
}