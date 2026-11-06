
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/controllers/login_controller.dart';
import 'package:nexus_driver_appclone/controllers/user_controller.dart';

class LoginBinding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }

}