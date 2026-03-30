import 'package:auth_screen/App/Utility/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
            /// ------------------ WELCOME TEXT ------------------
            accountText(),

            SizedBox(
              height: Get.height / 18.9,
            ),

            /// ------------------ USERNAME FIELD ------------------
            usernameField(),
            SizedBox(
              height: Get.height / 37.8,
            ),

            /// ------------------ ACCOUNT TEXT ------------------
            passwordField(),

            SizedBox(
              height: Get.height / 37.8,
            ),

            /// ------------------ CONFIRM PASSWORD FIELD ------------------
            confirmPasswordField(),
            SizedBox(
              height: Get.height / 37.8,
            ),

            /// ------------------ AGREEMENT TEXT ------------------
            agreementText(),

            SizedBox(
              height: Get.height / 50.4,
            ),

            /// ------------------ CREATE ACCOUNT BUTTON ------------------
            createAccountButton(),

            SizedBox(
              height: Get.height / 18.9,
            ),

            /// ------------------ SOCIAL LOGIN ------------------
            socialLoginText(),

            SizedBox(
              height: Get.height / 37.8,
            ),

            socialIcons(),

            /// ------------------ LOGIN TEXT ------------------
            Spacer(),
            loginText(),
          ],
        ),
      ),
    );
  }
}

/// ------------------ ACCOUNT TEXT ------------------
Widget accountText() {
  return Text(
    // Welcome back text
    'Create an \naccount!',
    style: TextStyle(
      fontFamily: 'Montserrat',
      fontWeight: FontWeight.w700,
      color: black,
      fontSize: Get.height / 16.8,
    ),
  );
}

/// ------------------ USERNAME FIELD ------------------
Widget usernameField() {
  return TextField(
    decoration: InputDecoration(
      // Username or Email
      hintText: "Username or Email",

      hintStyle: TextStyle(
        fontFamily: 'Montserrat',
        fontWeight: FontWeight.w500,
        color: darkGray,
        fontSize: Get.height / 42,
      ),
      // Person icon
      prefixIcon: const Icon(
        Icons.person,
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

/// ------------------ PASSWORD FIELD ------------------
Widget passwordField() {
  return TextField(
    obscureText: true,
    decoration: InputDecoration(
      // Password text
      hintText: "Password",
      hintStyle: TextStyle(
        fontFamily: 'Montserrat',
        fontWeight: FontWeight.w500,
        color: darkGray,
        fontSize: Get.height / 42,
      ),
      // Lock icon
      prefixIcon: const Icon(Icons.lock),

      // Visiblity icon
      suffixIcon: const Icon(Icons.visibility_outlined),
      filled: true,
      fillColor: lightGray,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          Get.height / 63,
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

/// ------------------ CONFIRM PASSWORD FIELD ------------------
Widget confirmPasswordField() {
  return TextField(
    obscureText: true,
    decoration: InputDecoration(
      // Password text
      hintText: "ConfirmPassword",
      hintStyle: TextStyle(
        fontFamily: 'Montserrat',
        fontWeight: FontWeight.w500,
        color: darkGray,
        fontSize: Get.height / 42,
      ),
      // Lock icon
      prefixIcon: const Icon(Icons.lock),
      // Visibility icon
      suffixIcon: const Icon(Icons.visibility_outlined),
      filled: true,
      fillColor: lightGray,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          Get.height / 63,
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

Widget agreementText() {
  return RichText(
    text: TextSpan(
      // By clicking text
      text: "By clicking the ",
      style: TextStyle(
        fontFamily: 'Montserrat',
        fontWeight: FontWeight.w500,
        color: darkGray,
        fontSize: Get.height / 63,
      ),
      children: [
        TextSpan(
          // Register text
          text: "Register",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w500,
            color: red,
            fontSize: Get.height / 63,
          ),
        ),
        // text
        TextSpan(
          text: " button, you agree to the public offer",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w500,
            color: darkGray,
            fontSize: Get.height / 63,
          ),
        ),
      ],
    ),
  );
}

/// ------------------ CREATE ACCOUNT BUTTON ------------------
Widget createAccountButton() {
  return Container(
    decoration: BoxDecoration(
      color: red,
      borderRadius: BorderRadius.circular(
        Get.height / 151.2,
      ),
    ),
    height: Get.height / 15.12,
    width: Get.width,
    child: Center(
      // Create Account text
      child: Text(
        'Create Account',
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

/// ------------------ SOCIAL LOGIN TEXT ------------------

Widget socialLoginText() {
  return Center(
    child: Text(
      // - OR Continue with - text
      "- OR Continue with -",
      style: TextStyle(
        fontFamily: 'Montserrat',
        fontWeight: FontWeight.w500,
        color: darkGray,
        fontSize: Get.height / 50.4,
      ),
    ),
  );
}

Widget socialIcons() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        height: Get.height / 14,
        width: Get.height / 14,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            Get.height / 15.12,
          ),
          border: Border.all(
            color: red,
          ),
        ),
        // Google logo image
        child: Padding(
          padding: EdgeInsets.all(
            Get.height / 75.6,
          ),
          child: Image.asset(
            'assets/images/logo1.png',
          ),
        ),
      ),
      SizedBox(
        width: Get.height / 75.6,
      ),
      Container(
        height: Get.height / 14,
        width: Get.height / 14,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            Get.height / 15.12,
          ),
          border: Border.all(
            color: red,
          ),
        ),
        // Apple logo image
        child: Padding(
          padding: EdgeInsets.all(
            Get.height / 75.6,
          ),
          child: Image.asset(
            'assets/images/logo2.png',
          ),
        ),
      ),
      SizedBox(
        width: Get.height / 75.6,
      ),
      Container(
        height: Get.height / 14,
        width: Get.height / 14,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            Get.height / 15.12,
          ),
          border: Border.all(
            color: red,
          ),
        ),
        // Facebook log image
        child: Padding(
          padding: EdgeInsets.all(
            Get.height / 75.6,
          ),
          child: Image.asset(
            'assets/images/logo3.png',
          ),
        ),
      ),
    ],
  );
}

/// ------------------ LOGIN TEXT ------------------

Widget loginText() {
  return Center(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Create an account text
        Text(
          "I Already Have an Account ",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w400,
            color: darkGray,
            fontSize: Get.height / 50.4,
          ),
        ),

        Text(
          // Login text 
          "Login",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w600,
            color: red,
            fontSize: Get.height / 50.4,
          ),
        ),
      ],
    ),
  );
}
