import 'package:flutter/material.dart';
import 'package:nexus_driver_appclone/view/profile.dart';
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
    return MaterialApp(
      home: Profile(),
      debugShowCheckedModeBanner: false,
    );
  }
}
