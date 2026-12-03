import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/controllers/settingController.dart';

import '../AppColors/colors.dart';

class SetingsScreen extends StatefulWidget {
  const SetingsScreen({super.key});

  @override
  State<SetingsScreen> createState() => _SetingsScreenState();
}

class _SetingsScreenState extends State<SetingsScreen> {
  final Settingcontroller settingcontroller = Get.find();
  @override
  Widget build(BuildContext context) {
    var iconColor = Color(0xFF8CFF3F);
    double coHeight =  Get.height * 0.06;
    List<String> textList = ["Night Mode","Change Brightness","Add Message Template","Sync Settings","Navigation Type","Privacy Policy","Hide Earning","Delete Account"];

    return Scaffold(
      body: Stack(
        children: [

          Positioned.fill(
            child: Image.asset(
              "assets/images/settingsBackgroundPic.png",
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
                      height: Get.height * 0.01,
                    ),
                    Row(
                      children: [
                        InkWell(
                          child: Icon(
                            Icons.arrow_back,
                            color: iconColor,
                            fontWeight: FontWeight.bold,
                          ),
                          onTap: (){
                            Get.back();
                          },
                        ),
                        Spacer(),
                        Spacer(),
                        Text(
                          "Settings",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Spacer(),
                        Spacer(),
                      ],
                    ),
                    SizedBox(
                      height: Get.height * 0.05,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.nights_stay_rounded,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                              "${textList[0]}",
                              style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                              ),
                          ),
                          Spacer(),
                          Obx(() => Switch(
                            value:settingcontroller.isNightMode.value,
                            activeThumbColor: AppColors.borderColor,
                            onChanged: (bool value) {
                              settingcontroller.toggleSwitch1(value) ;
                            },
                          ),),

                        ],
                      ),

                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.brightness_5_outlined,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            "${textList[1]}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 25,
                                color: AppColors.borderColor,

                            ),
                          ),
                        ],
                      ),

                    ),
                    SizedBox(
                        height: Get.height * 0.01,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.content_paste_rounded,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            "${textList[2]}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 25,
                              color: AppColors.borderColor,

                            ),
                          ),

                        ],
                      ),

                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.settings_suggest,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            "${textList[3]}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 25,
                              color: AppColors.borderColor,

                            ),
                          ),

                        ],
                      ),

                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.compare_arrows,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            "${textList[4]}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 25,
                              color: AppColors.borderColor,

                            ),
                          ),

                        ],
                      ),

                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.shield,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            "${textList[5]}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 25,
                              color: AppColors.borderColor,

                            ),
                          ),

                        ],
                      ),

                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.bar_chart_rounded,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            "${textList[6]}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Obx(() => Switch(
                            value:settingcontroller.ishideEarning.value,
                            activeThumbColor: AppColors.borderColor,
                            onChanged: (bool value) {
                              settingcontroller.toggleSwitch2(value) ;
                            },
                          ),),

                        ],
                      ),

                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),

                    Container(
                      height: coHeight,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: AppColors.borderColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,right: 20),
                            child: Icon(
                              Icons.delete_forever,
                              size: 25,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            "${textList[7]}",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 25,
                              color: AppColors.borderColor,

                            ),
                          ),

                        ],
                      ),

                    ),
                    SizedBox(
                      height: Get.height * 0.01,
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
