import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../services/api_service.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final storage = GetStorage();
  String? get token => storage.read<String>('token');

  final isLoading = false.obs;
  final email = ''.obs;
  final password = ''.obs;

  Future<void> login() async {
    try {
      isLoading.value = true;
      final t =
          await Get.find<ApiService>().login(email.value.trim(), password.value);
      storage.write('token', t);
      Get.offAllNamed(Routes.list);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    storage.remove('token');
    Get.offAllNamed(Routes.login);
  }
}
