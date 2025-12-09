import 'package:flutter/services.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';

class Validator{
  static String? validateMobileNumber(String mobileNo) {
    if (mobileNo.isEmpty) {
      return 'Mobile number can\'t be empty';
    } else if (!RegExp(r'^[6-9]\d{9}$').hasMatch(mobileNo)) {
      return 'Enter a valid mobile number';
    }
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password can\'t be empty';
    } else if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }
  static String? validateEmail(String email) {
    if (email.isEmpty) {
      return "Email can't be empty";
    } else if (!GetUtils.isEmail(email)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? validateFullName(String name) {
    if (name.trim().isEmpty) {
      return "Full Name can't be empty";
    } else if (name.length < 3 || name.length > 50) {
      return 'Enter valid full name';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(name)) {
      return 'Enter valid full name';
    }
    return null;
  }

  static String? validateCompanyName(String companyName) {
    if (companyName.trim().isEmpty) {
      return "Company Name can't be empty";
    } else if (companyName.length < 3 || companyName.length > 50) {
      return 'Enter valid Company name';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(companyName)) {
      return 'Enter valid Company name';
    }
    return null;
  }

  static String? validateDesignation(String designation) {
    if (designation.trim().isEmpty) {
      return "Designation can't be empty";
    } else if (designation.length < 3 || designation.length > 50) {
      return 'Enter valid Designation';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(designation)) {
      return 'Enter valid Designation';
    }
    return null;
  }
}

class CustomTextInputFormatter {
  static List<TextInputFormatter> usernameInputFormatter(
      {required bool capitalized}) {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        return newValue.copyWith(
            text: capitalized != null && capitalized == true
                ? newValue.text.toUpperCase()
                : newValue.text);
      })
    ];
  }

  static List<TextInputFormatter> mobileNumberInputFormatter() {
    return [LengthLimitingTextInputFormatter(10),FilteringTextInputFormatter.digitsOnly];

  }

  static List<TextInputFormatter> emailNumberInputFormatter() {
    return [LengthLimitingTextInputFormatter(35)];
  }

  static List<TextInputFormatter> uppercaseInputFormatter() {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        final text = newValue.text;
        if (text.isEmpty) {
          return newValue;
        }
        final regExp = RegExp(r'^[A-Z0-9 ]*$');

        if (regExp.hasMatch(text)) {
          return newValue;
        }
        return oldValue;
      }),
    ];
  }

  static List<TextInputFormatter> descriptionInputFormatter() {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        final text = newValue.text;
        if (text.isEmpty) {
          return newValue;
        }
        final regExp = RegExp(r'^[a-zA-Z0-9#/\-(),. ]*$');

        if (regExp.hasMatch(text)) {
          return newValue;
        }
        return oldValue;
      }),
    ];
  }
}
