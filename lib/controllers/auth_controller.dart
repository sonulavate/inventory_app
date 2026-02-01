import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../services/storage_service.dart';

class AuthController extends GetxController {
  void login(String email, String password) {
    // (Local auth – no validation needed)
    StorageService.setLogin(true);
    Get.offAllNamed(AppRoutes.home);
  }

  void logout() {
    StorageService.clearAll();
    Get.offAllNamed(AppRoutes.login);
  }
}
