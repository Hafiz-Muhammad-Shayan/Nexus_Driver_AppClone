
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/controllers/dashBoardController.dart';
import 'package:nexus_driver_appclone/controllers/login_controller.dart';
import 'package:nexus_driver_appclone/controllers/user_controller.dart';

class DashBoardBinding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<Dashboardcontroller>(() => Dashboardcontroller());
  }

}