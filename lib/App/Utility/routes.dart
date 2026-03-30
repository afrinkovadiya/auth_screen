import 'package:auth_screen/App/Forgot%20Password/forgotpassword_screen.dart';
import 'package:auth_screen/App/Sign%20In/signin_screen.dart';
import 'package:auth_screen/App/Sign%20UP/signup_screen.dart';
import 'package:auth_screen/App/Splash/splash_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String signin = '/signin';
  static const String signup = '/signup';
  static const String forgotpassword = '/forgotpassword';

  static List<GetPage> routes = [
    GetPage(name: splash, page: () => SplashScreen()),
    GetPage(name: signin, page: () => SigninScreen()),
    GetPage(name: signup, page: () => SignupScreen()),
    GetPage(name: forgotpassword, page: () => ForgotpasswordScreen()),
  ];
}
