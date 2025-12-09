import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodel/splash_screen_viewmodel.dart';

class SplashView extends StatelessWidget {
  SplashView({super.key});

  final controller = Get.put(SplashViewModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const CircularProgressIndicator(
              color: Colors.blue,
            );
          } else {
            return const Text(
              "Loading...",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            );
          }
        }),
      ),
    );
  }
}
