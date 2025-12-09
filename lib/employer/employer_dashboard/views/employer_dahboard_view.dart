import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/employee_or_user/login/viewmodel/login_viewmodel.dart';
import 'package:new_learning_project/utils/widget_utils.dart';

import '../../employer_chat_messaging/views/employer_chat_screen.dart';

class EmployerDashboardView extends StatelessWidget {
  EmployerDashboardView({super.key});

  final LoginController loginController = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
      appbar: AppBar(
        title: const Text('My Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat),
            onPressed: () {
              final employerId = FirebaseAuth.instance.currentUser!.uid;

              Get.to(() => EmployerChatListView(employerId: employerId));
            },
          ),


          IconButton(
            onPressed: () => loginController.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],

      ),
      body: const Center(
        child: Text(
          "Welcome, Employer!",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
