import 'package:get/get.dart';
import '../controllers/admin_user_create_controller.dart';

class AdminUserCreateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminUserCreateController>(
      () => AdminUserCreateController(),
    );
  }
}