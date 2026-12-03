
import 'package:get/get.dart';

class Settingcontroller extends GetxController{

  var isNightMode = false.obs;
  var ishideEarning = false.obs;

  void toggleSwitch1(bool value){
    isNightMode.value = value;
  }
  void toggleSwitch2(bool value){
    ishideEarning.value = value;
  }
}
