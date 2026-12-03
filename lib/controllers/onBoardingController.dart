
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';

class Onboardingcontroller extends GetxController{
  final box = Hive.box("myBox"); // Ya jo box aap use kar rahe hain
  var currentIndex = 0.obs;
  final List onBoardingData = [
    {
      "image": "assets/images/slide1.png",
      "title": "Real-Time Tracking",
      "desc": "Monitor your delivery routes and live location effortlessly with high precision."
    },
    {
      "image": "assets/images/slide2.png",
      "title": "Secure Orders",
      "desc": "Manage driver assignments securely and receive instant updates."
    },
    {
      "image": "assets/images/slide3.png",
      "title": "Start Earning",
      "desc": "Accept trips instantly and grow your earnings right from your mobile app."
    },
  ];


}