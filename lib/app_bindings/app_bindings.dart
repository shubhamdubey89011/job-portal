import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/dashboard/viewmodel/dashboard_controller.dart';
import 'package:new_learning_project/employee_or_user/jobs_listing/viewmodel/skills_controller.dart';
import 'package:new_learning_project/employee_or_user/login/viewmodel/login_viewmodel.dart';
import 'package:new_learning_project/employee_or_user/profile/viewmodel/profile_controller.dart';
import '../bottom_navigation_bar/viewmodel/bottom_navigation_bar_viewmodel.dart';
import '../employer/employer_add_job/viewmodel/employer_add_job_viewmodel.dart';
import '../employer/employer_bottom_nav_bar/viewmodel/employer_bottom_nav_bar_viewmodel.dart';
import '../employee_or_user/hr/viewmodel/hr_viewmodel.dart';

class AppBindings extends Bindings {

  @override
  void dependencies() {
    // TODO: implement dependencies

    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    Get.lazyPut<HRController>(() => HRController(), fenix: true);
    Get.lazyPut<SkillsController>(() => SkillsController(), fenix: true);
    Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    Get.lazyPut<EmployerBottomNavBarController>(() => EmployerBottomNavBarController(), fenix: true);
    Get.lazyPut<EmployerAddJobViewmodel>(() => EmployerAddJobViewmodel(), fenix: true);
    Get.put<UserBottomNavBarController>(UserBottomNavBarController(), permanent: true);
  }
}