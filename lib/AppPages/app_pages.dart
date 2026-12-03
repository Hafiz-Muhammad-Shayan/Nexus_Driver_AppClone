
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/Bindings/dashBoardBinding.dart';
import 'package:nexus_driver_appclone/Bindings/login_Binding.dart';
import 'package:nexus_driver_appclone/Bindings/profile_Binding.dart';
import 'package:nexus_driver_appclone/Bindings/settingsBinding.dart';
import 'package:nexus_driver_appclone/Bindings/walkThgScreens.dart';
import 'package:nexus_driver_appclone/view/mainNavigatorView.dart';
import 'package:nexus_driver_appclone/view/setings_screen.dart';
import 'package:nexus_driver_appclone/view/dashBoardView.dart';
import 'package:nexus_driver_appclone/view/logIn_screen.dart';
import 'package:nexus_driver_appclone/view/profile_view.dart';
import 'package:nexus_driver_appclone/view/regist_token.dart';
import 'package:nexus_driver_appclone/view/walkThroughScreens/onBoardingScreens.dart';

class AppPages {

  static final routes = [
    GetPage(
      name: AppRoutes.walkThghScreens,
      page: () => const OnboardingScreen(),
      binding: WalkScreensBinding(),
    ),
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
    GetPage(
      name: AppRoutes.dashBoardScreen,
      page: () => const MainNavigatorView(),
      binding: DashBoardBinding(),
    ),
    GetPage(
      name: AppRoutes.ntgScreen,
      page: () => const RegistToken(),
      // binding: DashBoardBinding(),
    ),
    GetPage(
      name: AppRoutes.settingsScreen,
      page: () => const SetingsScreen(),
      binding: Settingsbinding(),
    ),
    

  ] ;
}