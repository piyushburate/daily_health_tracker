import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../services/auth_service.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  var user = Rx<GoogleSignInAccount?>(null);

  bool isLoggedInUser() {
    return user.value != null;
  }

  void login() async {
    user.value = await _authService.signInWithGoogle();
    if (user.value != null) {
      Get.offAllNamed(AppRoutes.home);
    }
  }

  void logout() async {
    await _authService.signOut();
    user.value = null;
    Get.offAllNamed(AppRoutes.login);
  }
}
