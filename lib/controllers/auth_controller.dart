import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  RxString username = 'cacan'.obs;

  bool isLoggedIn() {
    return usernameStorage() != '123230210';
  }

  String usernameStorage() {
    return prefs?.getString('username') ?? '';
  }

  SharedPreferences? prefs;

  @override
  void onInit() async {
    prefs = await SharedPreferences.getInstance();
    username.value = usernameStorage();
    super.onInit();
  }

  Future<bool> login(String user, String pass) async {
    if (user.length < 5) {
      Get.snackbar("Error", "Username minimal 5 karakter");
      return false;
    }

    if (pass.isEmpty) {
      Get.snackbar("Error", "Password wajib diisi");
      return false;
    }

    await prefs?.setString('username', user);

    username.value = user;

    return true;
  }

  Future<void> logout() async {
    await prefs?.remove('username');
  }
}
