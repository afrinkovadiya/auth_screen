import 'package:auth_screen/App/Sign%20In/signin_controller.dart';
import 'package:auth_screen/App/Utility/color.dart';
import 'package:auth_screen/App/Utility/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetController());

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(
          Get.height / 37.8,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ------------------ WELCOME TEXT ------------------
            welcomeText(),

            SizedBox(
              height: Get.height / 18.9,
            ),

            /// ------------------ USERNAME FIELD ------------------
            usernameField(controller),
            SizedBox(
              height: Get.height / 37.8,
            ),

            /// ------------------ PASSWORD FIELD ------------------
            passwordField(controller),

            SizedBox(
              height: Get.height / 37.8,
            ),

            /// ------------------ FORGOT PASSWORD ------------------
            forgotPassword(),

            SizedBox(
              height: Get.height / 25.2,
            ),

            /// ------------------ LOGIN BUTTON ------------------
            loginButton(controller),

            SizedBox(
              height: Get.height / 18.9,
            ),

            /// ------------------ SOCIAL LOGIN ------------------
            socialLoginText(),

            SizedBox(
              height: Get.height / 37.8,
            ),

            socialIcons(),

            /// ------------------ SIGN UP TEXT ------------------
            Spacer(),

            signupText(),
          ],
        ),
      ),
    );
  }
}

/// ------------------ WELCOME TEXT ------------------
Widget welcomeText() {
  return Text(
    // Welcome back text
    'Welcome\nBack!',
    style: TextStyle(
      fontFamily: 'Montserrat',
      fontWeight: FontWeight.w700,
      color: black,
      fontSize: Get.height / 16.8,
    ),
  );
}

/// ------------------ USERNAME FIELD ------------------
Widget usernameField(ForgetController controller) {
  return Column(
    children: [
      TextField(
        controller: controller.email,
        onChanged: (value) {
          controller.validemail(value);
        },
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.w500,
          color: darkGray,
          fontSize: Get.height / 42,
        ),
        decoration: InputDecoration(
          // Username or Email
          hintText: "Username or Email",

          hintStyle: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w500,
            color: darkGray,
            fontSize: Get.height / 42,
          ),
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
      ),

      Obx(
        () => controller.emailError.value == ""
            ? SizedBox.shrink()
            : Padding(
                padding: EdgeInsetsGeometry.only(
                  top: Get.height / 75.6,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    controller.emailError.value,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: Get.height / 50.4,
                      fontWeight: FontWeight.w400,
                      color: red,
                    ),
                  ),
                ),
              ),
      ),
    ],
  );
}

/// ------------------ PASSWORD FIELD ------------------
Widget passwordField(ForgetController controller) {
  return Column(
    children: [
      TextField(
        controller: controller.password,
        onChanged: (value) {
          controller.validPassword(value);
        },

        decoration: InputDecoration(
          // Password text
          hintText: "Password",
          hintStyle: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w500,
            color: darkGray,
            fontSize: Get.height / 42,
          ),
          prefixIcon: const Icon(Icons.lock),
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
      ),

      Obx(
        () => controller.passwordError.value == ""
            ? SizedBox.shrink()
            : Padding(
                padding: EdgeInsetsGeometry.only(
                  top: Get.height / 75.6,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    controller.passwordError.value,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: Get.height / 50.4,
                      fontWeight: FontWeight.w400,
                      color: red,
                    ),
                  ),
                ),
              ),
      ),
    ],
  );
}

/// ------------------ FORGOT PASSWORD ------------------
Widget forgotPassword() {
  return Align(
    alignment: Alignment.centerRight,
    // Forgot Password text
    child: GestureDetector(
      onTap: () {
        Get.toNamed(AppRouter.forgotpassword);
      },
      child: Text(
        "Forgot Password?",
        style: TextStyle(
          color: red,
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.w400,
          fontSize: Get.height / 50.4,
        ),
      ),
    ),
  );
}

/// ------------------ LOGIN BUTTON ------------------
Widget loginButton(ForgetController controller) {
  return GestureDetector(
    onTap: () {
      controller.saveUserData();
    },

    child: Container(
      decoration: BoxDecoration(
        color: red,
        borderRadius: BorderRadius.circular(
          Get.height / 151.2,
        ),
      ),
      height: Get.height / 13.74,
      width: Get.width,
      child: Center(
        // Login text
        child: Text(
          'Login',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w600,
            color: white,
            fontSize: Get.height / 37.8,
          ),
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

/// ------------------ SIGN UP TEXT ------------------

Widget signupText() {
  return Center(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Create an account text
        Text(
          "Create An Account ",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w400,
            color: darkGray,
            fontSize: Get.height / 50.4,
          ),
        ),

        GestureDetector(
          onTap: () {
            Get.toNamed(AppRouter.signup);
          },
          child: Text(
            "Sign Up",
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w600,
              color: red,
              fontSize: Get.height / 50.4,
            ),
          ),
        ),
      ],
    ),
  );
}
