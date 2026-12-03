import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:nexus_driver_appclone/controllers/dashBoardController.dart';
import 'package:nexus_driver_appclone/view/booking_Scrn.dart';
import 'package:nexus_driver_appclone/AppColors/colors.dart';
import 'package:nexus_driver_appclone/view/regist_token.dart';
import 'package:nexus_driver_appclone/setings_screen.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  Dashboardcontroller dashboardcontroller = Get.find();
  final box = Hive.box("myBox");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Positioned.fill(
              child: Image.asset(
                "assets/images/dashboardBackground.png",
                fit: BoxFit.fill,
              ),
              ),

          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.05),
            ),
          ),

          SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 0,left: 20,right: 20),
                child: Column(
                  children: [
                    SizedBox(
                      height: Get.height * 0.05,
                    ),
                    Row(
                      children: [
                        Text(
                            "Driver Dashboard",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Spacer(),

                        InkWell(
                          onTap: (){
                            box.put("isLogin", false) ;
                            dashboardcontroller.logOutUser() ;
                            print("logout hogya") ;
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                              decoration: BoxDecoration(
                                color: Color(0xFF00100C),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.5,
                                )
                              ),
                              child: Icon(
                                  Icons.power_settings_new_sharp,
                                color: icon_color,
                                  size: 20,
                              )),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height * 0.04,
                    ),

                    Row(
                      children: [
                        Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: NetworkImage(
                                    "${box.get("driverImage")}",
                                  ),
                                fit: BoxFit.cover,
                              ),
                                color: Color(0xFF00100C),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.5,
                                )
                            ),
                          
                        ),
                        SizedBox(
                          width: Get.width * 0.02,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 3),
                              child: Text(
                                  "Welcome Back !",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 3,top: 3),
                              child: Text(
                                  "${box.get("driverName")}",
                                style: TextStyle(
                                  color: icon_color,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Row(
                                children: [
                                  Icon(
                                      Icons.perm_contact_calendar_outlined,
                                      size: 25,
                                      color: icon_color,
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                      "55",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  Container(
                                    height: 25,
                                    width: 1,
                                    color: icon_color,
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  Icon(
                                    Icons.assignment,
                                    size: 25,
                                    color: icon_color,
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    "0",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Column(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: Color(0xFF00100C),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: borderColor,
                                    width: 1.5,
                                  )
                              ),
                              child: Icon(
                                Icons.call,
                                color: Color(0xFF39FF14),
                                size: 20,
                              ),
                            ),
                            SizedBox(
                              height: 3,
                            ),
                            Text(
                                "Phone",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height * 0.01,
                    ),

                    Row(
                      children: [
                        Icon(
                            Icons.location_pin,
                            color: icon_color,
                        ),
                        SizedBox(
                          width: Get.width * 0.03,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "W454+VGX, National Cement Employess CHS,",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              height: Get.height * 0.001,
                            ),
                            Text(
                              "Karachi, Sindhi, , Pakistan",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(
                      height: Get.height * 0.02,
                    ),

                    SizedBox(
                      width: double.infinity,
                      height: Get.height * 0.06,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: icon_color,
                          side: BorderSide(
                            color: borderColor,
                            width: 1.5,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.timer,
                              size: 25,
                            ),

                            SizedBox(
                              width: Get.width * 0.03,
                            ),

                            Text(
                              '0hr 1min 26sec',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),

                            Spacer(),

                            Icon(
                              Icons.dashboard,
                              size: 25,
                            ),

                          ],
                        ),
                      ),
                    ),

                    SizedBox(
                      height: Get.height * 0.08,
                    ),

                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              // Messages screen
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xCC001611),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color:borderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF39FF14).withOpacity(0.25),
                                    blurRadius: 15,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.mail,
                                    color: Color(0xFF7CFF32),
                                    size: 30,
                                  ),
                                  Text(
                                    'Messages',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            width: Get.width * 0.03,
                          ),
                          InkWell(
                            onTap: () {
                                    Navigator.push(
                                        context, MaterialPageRoute(
                                        builder: (context) => BookingScrn(),
                                    ));
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xCC001611),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color:borderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF39FF14).withOpacity(0.25),
                                    blurRadius: 15,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.check_circle_outline_sharp,
                                    color: Color(0xFF7CFF32),
                                    size: 30,
                                  ),
                                  Text(
                                    "Booking",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),

                    SizedBox(
                      height: Get.height * 0.009,
                    ),

                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              // Messages screen
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xCC001611),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF39FF14).withOpacity(0.25),
                                    blurRadius: 15,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.coffee,
                                    color: Color(0xFF7CFF32),
                                    size: 30,
                                  ),
                                  Text(
                                    "Break",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            width: Get.width * 0.03,
                          ),
                          InkWell(
                            onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SetingsScreen(),));
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xCC001611),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color:borderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF39FF14).withOpacity(0.25),
                                    blurRadius: 15,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.settings_outlined,
                                    color: Color(0xFF7CFF32),
                                    size: 30,
                                  ),
                                  Text(
                                    "Settings",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),

                    SizedBox(
                      height: Get.height * 0.009,
                    ),

                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              // Messages screen
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xCC001611),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF39FF14).withOpacity(0.25),
                                    blurRadius: 15,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.warning_outlined,
                                    color: Color(0xFF7CFF32),
                                    size: 30,
                                  ),
                                  Text(
                                    "Panic",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            width: Get.width * 0.03,
                          ),
                          InkWell(
                            onTap: () {
                              // Navigator.push(
                              //   context, MaterialPageRoute(
                              //   builder: (context) => RegistToken(),));
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: const Color(0xCC001611),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF39FF14).withOpacity(0.25),
                                    blurRadius: 15,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_chart,
                                    color: Color(0xFF7CFF32),
                                    size: 30,
                                  ),
                                  Text(
                                    "Statics",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ),

        ],
      ),
    );
  }
}
