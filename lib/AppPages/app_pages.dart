
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/Bindings/login_Binding.dart';
import 'package:nexus_driver_appclone/Bindings/profile_Binding.dart';
import 'package:nexus_driver_appclone/logIn_screen.dart';
import 'package:nexus_driver_appclone/view/profile_view.dart';

class AppPages {

  static final routes = [
    GetPage(
        name: AppRoutes.profileScreen,
        page: () => const ProfileView(),
        binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.loginScreen,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),

  ] ;
}