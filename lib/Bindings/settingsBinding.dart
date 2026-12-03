
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/controllers/settingController.dart';

class Settingsbinding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<Settingcontroller>(() => Settingcontroller());
  }

}