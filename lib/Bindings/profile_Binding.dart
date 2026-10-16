
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/controllers/user_controller.dart';

class ProfileBinding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<Usercontroller>(() => Usercontroller());
  }

}