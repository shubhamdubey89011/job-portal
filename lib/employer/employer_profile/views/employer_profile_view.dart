import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../utils/color_constants.dart';
import '../../../utils/validators.dart';
import '../../../utils/widget_utils.dart';
import '../viewmodel/employer_profile_viewmodel.dart';

class EmployerProfileView extends StatelessWidget {
  EmployerProfileView({super.key});

  final EmployerProfileController controller =
  Get.put(EmployerProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employer Profile'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _validatedField(
                controller: controller.fullNameController,
                label: "Full Name",
                validator: (v) => Validator.validateFullName(v ?? ""),
              ),
              WidgetUtils.appTextField(
                floatingLabelStyle: TextStyle(
                  color: ColorConstants.darkGreyColor,
                ),
                context: context,
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                labelText: "Email",
                labelStyle: TextStyle(color: ColorConstants.darkGreyColor),
                hintText: "Enter your email",
                hintStyle: TextStyle(color: ColorConstants.darkGreyColor),
                prefixIcon: Icon(
                  Icons.email,
                  color: ColorConstants.darkGreyColor,
                ),
                enabled: false,
                onChanged: (value) {},
              ),


              _validatedField(
                controller: controller.companyNameController,
                label: "Company Name",
                validator: (v) => Validator.validateCompanyName(v ?? ""),
                inputFormatters: CustomTextInputFormatter.uppercaseInputFormatter(),
              ),

              _validatedField(
                controller: controller.designationController,
                label: "Designation",
                validator: (v) => Validator.validateDesignation(v ?? ""),
              ),

              _validatedField(
                controller: controller.mobileNumberController,
                label: "Mobile Number",
                validator: (v) => Validator.validateMobileNumber(v ?? ""),
                inputFormatters: CustomTextInputFormatter.mobileNumberInputFormatter(),
              ),

              _buildTextField(controller.statusController, 'Status'),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: controller.saveProfile,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Save Profile'),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _validatedField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: validator,
      ),
    );
  }

}
