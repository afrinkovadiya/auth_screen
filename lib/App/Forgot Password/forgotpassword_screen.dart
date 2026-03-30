import 'package:auth_screen/App/Utility/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotpasswordScreen extends StatelessWidget {
  const ForgotpasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(
          Get.height / 37.8,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ------------------ FORGET PASSWORD TEXT ------------------
            forgetPasswordText(),

            SizedBox(
              height: Get.height / 18.9,
            ),

            /// ------------------ EMAL ADDRESS FIELD ------------------
            emailAddressField(),
            SizedBox(
              height: Get.height / 37.8,
            ),

            /// ------------------ HELPER TEXT ------------------
            helperText(),

            SizedBox(
              height: Get.height / 37.8,
            ),

            /// ------------------ SUBMIT BUTTON ------------------
            submitButton(),
          ],
        ),
      ),
    );
  }
}

/// ------------------ FORGET PASSWORD TEXT ------------------
Widget forgetPasswordText() {
  return Text(
    // Welcome back text
    'Forgot\npassword?',
    style: TextStyle(
      fontFamily: 'Montserrat',
      fontWeight: FontWeight.w700,
      color: black,
      fontSize: Get.height / 16.8,
    ),
  );
}

/// ------------------ EMAIL ADDRESS FIELD ------------------
Widget emailAddressField() {
  return TextField(
    decoration: InputDecoration(
      // Username or Email
      hintText: "Enter your email address",

      hintStyle: TextStyle(
        fontFamily: 'Montserrat',
        fontWeight: FontWeight.w500,
        color: darkGray,
        fontSize: Get.height / 42,
      ),
      prefixIcon: const Icon(
        Icons.email_outlined,
      ),
      filled: true,
      fillColor: lightGray,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          Get.height / 63,
        ),
        borderSide: BorderSide(
          color: darkGray,
          width: Get.height / 75.6,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(
            Get.height / 63,
          ),
        ),
        borderSide: BorderSide(
          color: darkGray,
        ),
      ),
    ),
  );
}

/// ------------------ HELPER TEXT ------------------
Widget helperText() {
  return RichText(
    text: TextSpan(
      children: [
        // * text
        TextSpan(
          text: "* ",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w500,
            color: red,
            fontSize: Get.height / 42,
          ),
        ),
        // text
        TextSpan(
          text: "We will send you a message to set or reset your new password",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w500,
            color: darkGray,
            fontSize: Get.height / 42,
          ),
        ),
      ],
    ),
  );
}

/// ------------------ SUBMIT BUTTON ------------------
Widget submitButton() {
  return Container(
    decoration: BoxDecoration(
      color: red,
      
      borderRadius: BorderRadius.circular(
        Get.height / 151.2,
      ),
    ),
    height: Get.height / 13.74,
    width: Get.width,
    child: Center(
      //  Submit text
      child: Text(
        'Submit',
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.w600,
          color: white,
          fontSize: Get.height / 37.8,
        ),
      ),
    ),
  );
}
