import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_learning_project/utils/widget_utils.dart';
import 'package:new_learning_project/utils/validators.dart';
import '../../../utils/color_constants.dart';
import '../viewmodel/login_viewmodel.dart';

class LoginView extends StatelessWidget {
  final LoginController loginController = Get.find<LoginController>();
  final _formKey = GlobalKey<FormState>();

  LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login with Email'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Obx(() {
        if (loginController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                WidgetUtils.appTextField(
                  context: context,
                  controller: loginController.emailController,
                  labelText: "Email",
                  hintText: "Enter your email",
                  floatingLabelStyle: TextStyle(
                    color: ColorConstants.darkFontColor,
                  ),
                  hintStyle: TextStyle(color: ColorConstants.darkFontColor),
                  labelStyle: TextStyle(color: ColorConstants.darkFontColor),
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icon(
                    Icons.email,
                    color: ColorConstants.darkFontColor,
                  ),
                  validator: (value) => Validator.validateEmail(value ?? ""),
                  inputFormatter:
                      CustomTextInputFormatter.emailNumberInputFormatter(),
                  onChanged: (value) {},
                ),

                const SizedBox(height: 20),

                WidgetUtils.appTextField(
                  context: context,
                  controller: loginController.passwordController,
                  labelText: "Password",
                  hintText: "Enter your password",
                  floatingLabelStyle: TextStyle(
                    color: ColorConstants.darkFontColor,
                  ),
                  hintStyle: TextStyle(color: ColorConstants.darkFontColor),
                  labelStyle: TextStyle(color: ColorConstants.darkFontColor),
                  obscured: true,
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: ColorConstants.darkFontColor,
                  ),
                  validator: (value) => Validator.validatePassword(value ?? ""),
                  inputFormatter: CustomTextInputFormatter.usernameInputFormatter(
                    capitalized: false,
                  ),
                  onChanged: (value) {},
                ),

                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // loginController.loginOrRegisterUser();
                      loginController.showRoleSelectionDialog(context, loginController);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Login",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
