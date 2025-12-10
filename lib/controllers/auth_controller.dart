import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import '../utils/auth_service.dart';
import '../config/routes.dart';

class AuthController extends GetxController {
  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = true.obs;
  final themeController = Get.put(ThemeController());
  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    await themeController.getTemplate();
    isLoading.value = true;
    isLoggedIn.value = await AuthService.isLoggedIn();
    isLoading.value = false;
  }

  String getInitialRoute() {
    return isLoggedIn.value ? AppRoutes.home : AppRoutes.login;
  }

  Future<void> logout() async {
    await AuthService.removeToken();
    isLoggedIn.value = false;
    Get.offAllNamed(AppRoutes.login);
  }

  Future<void> login(String token) async {
    await AuthService.saveToken(token);
    isLoggedIn.value = true;
  }
}
