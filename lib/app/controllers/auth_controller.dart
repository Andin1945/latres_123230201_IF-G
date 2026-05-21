import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../routes/app_pages.dart';

class AuthController extends GetxController {
  RxBool isLoggedIn = false.obs;

  final String validUsername = 'admin';
  final String validPassword = '12345';

  @override
  void onInit() {
    super.onInit();
    checkSession();
  }

  Future<void> checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('is_logged_in') ?? false;
  }

  Future<void> login(String username, String password) async {
    if (username == validUsername && password == validPassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_logged_in', true);

      isLoggedIn.value = true;

      Get.snackbar(
        'Success!',
        'Logged in successfully',
        snackPosition: SnackPosition.TOP,
      );

      Get.offAllNamed(Routes.characters);
    } else {
      Get.snackbar(
        'Failed!',
        'Username or password is incorrect',
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('is_logged_in');

    isLoggedIn.value = false;

    Get.offAllNamed(Routes.login);

    Get.snackbar(
      'Success!',
      'Logged out successfully',
      snackPosition: SnackPosition.TOP,
    );
  }
}
