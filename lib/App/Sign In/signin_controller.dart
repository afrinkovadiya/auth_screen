import 'package:auth_screen/App/Utility/color.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ForgetController extends GetxController {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  RxString emailError = "".obs;
  RxString passwordError = "".obs;

  void validemail(String value) {
    if (value.isEmpty) {
      emailError.value = "enter your email";
    } else if (!GetUtils.isEmail(value)) {
      emailError.value = "Invalid Email";
    } else {
      emailError.value = "";
    }
  }

  void validPassword(String value) {
    if (value.isEmpty) {
      passwordError.value = 'enter your password';
    } else if (value.length < 6) {
      passwordError.value = 'Enter a valid 6-digit password.';
    } else {
      passwordError.value = "";
    }
  }

  void saveUserData() {
    if (email.text == '') {
      emailError.value = "Email is required";
    }

    if (password.text == '') {
      passwordError.value = "Password is required";
    }

    if (emailError.value == "" && passwordError.value == "" && email.text.isNotEmpty && password.text.isNotEmpty) {
      // Save User Data
      Get.snackbar("Success", "User data saved successfully");
    } else {
      Get.snackbar(
        "Invalid Input",
        "User data is required",
        backgroundColor: red,
        colorText: white,
        snackPosition: SnackPosition.TOP, // ya BOTTOMl5

        margin: EdgeInsets.all(
          Get.height / 63,
        ),
        borderRadius: Get.height / 75.6,
      );
    }
  }
}
