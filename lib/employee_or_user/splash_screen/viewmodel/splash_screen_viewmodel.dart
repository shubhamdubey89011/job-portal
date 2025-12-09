import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:new_learning_project/routing/route_constants.dart';
import 'package:new_learning_project/firebase_options.dart';

class SplashViewModel extends GetxController {
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _checkUserStatus();
  }

  Future<void> _checkUserStatus() async {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      await Future.delayed(const Duration(seconds: 2)); // brief splash delay

      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');
      final role = prefs.getString('role');

      print("🧾 Splash: userId=$userId, role=$role");

      if (userId == null || role == null) {
        Get.offAllNamed(PathName.login);
        return;
      }

      if (role == 'employer') {
        final employerDoc = await FirebaseFirestore.instance
            .collection('employers')
            .doc(userId)
            .get();

        if (employerDoc.exists) {
          bool profileCompleted = employerDoc.data()?['profileCompleted'] ?? false;

          if (profileCompleted) {
            Get.offAllNamed(PathName.employerBottomNavBar);
          } else {
            Get.offAllNamed(
              PathName.employerProfileView,
              arguments: {'employerId': userId},
            );
          }
        } else {
          Get.offAllNamed(PathName.login);
        }

      } else {
        final userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .get();

        if (userDoc.exists) {
          Get.offAllNamed(PathName.bottomNavBar);
        } else {
          Get.offAllNamed(PathName.login);
        }
      }
    } catch (e) {
      print("⚠️ Error in SplashViewModel: $e");
      Get.offAllNamed(PathName.login);
    } finally {
      isLoading.value = false;
    }
  }
}
