import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/AppPages/app_pages.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/Bindings/profile_Binding.dart';
import 'package:nexus_driver_appclone/view/profile_view.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main ()   async {
  WidgetsFlutterBinding.ensureInitialized();

  //  Initialize Hive
  await Hive.initFlutter();
  //  Open a box
  await Hive.openBox("myBox");

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      // home: ProfileView(),
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.profileScreen,
      getPages: AppPages.routes,
    );
  }
}
