
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/controllers/login_controller.dart';
import 'package:nexus_driver_appclone/controllers/onBoardingController.dart';
import 'package:nexus_driver_appclone/controllers/user_controller.dart';

class WalkScreensBinding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<Onboardingcontroller>(() => Onboardingcontroller());
  }

}