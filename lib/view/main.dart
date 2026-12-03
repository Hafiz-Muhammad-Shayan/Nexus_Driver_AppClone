import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/AppPages/app_pages.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/Bindings/profile_Binding.dart';
import 'package:nexus_driver_appclone/appServices/notificationService.dart';
import 'package:nexus_driver_appclone/view/dashBoardView.dart';
import 'package:nexus_driver_appclone/view/profile_view.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nexus_driver_appclone/view/walkThroughScreens/onBoardingScreens.dart';

@pragma("vm:entry-point")
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("Handling a background message: ${message.notification?.title}");
}

Future<void> main ()   async {
  WidgetsFlutterBinding.ensureInitialized();
  //  Initialize Hive
  await Hive.initFlutter();
  //  Open a box
  await Hive.openBox("myBox");
  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await Notificationservice.initialize();

  // final User? currentUser = FirebaseAuth.instance.currentUser;

  final box = Hive.box("myBox");

  final bool isFirstTime = box.get("isFirstTime", defaultValue: true) as bool;
  final bool isLogin = box.get("isLogin", defaultValue: false) as bool;
  final bool ntgCompleted = box.get("ntgCompleted", defaultValue: false) as bool;

  runApp(
      MyApp(
        isFirstTime: isFirstTime,
        isLogin: isLogin,
        ntgCompleted: ntgCompleted,
      ),
  );
}

class MyApp extends StatelessWidget {
  final bool isFirstTime ;
  final bool isLogin ;
  final bool ntgCompleted ;

  const MyApp({
    super.key,
    required this.isFirstTime ,
    required this.isLogin ,
    required this.ntgCompleted ,
  });

  @override
  Widget build(BuildContext context) {

    String getInitialRoute () {
      if (isFirstTime){
        return AppRoutes.walkThghScreens ;
      } else if (!isLogin){
        return AppRoutes.loginScreen ;
      }else if (!ntgCompleted){
        return AppRoutes.ntgScreen ;
      } else {
        return AppRoutes.dashBoardScreen ;
      }
    }
    return  GetMaterialApp(
      // home: OnboardingScreen(),
      debugShowCheckedModeBanner: false,
      initialRoute: getInitialRoute(),
      getPages: AppPages.routes,
    );
  }
}
