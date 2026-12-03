import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/components/profile_text.dart';
import 'package:nexus_driver_appclone/view/setings_screen.dart';

import '../AppColors/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Box box = Hive.box("myBox");

    final String driverName = (box.get("driverName") ?? "Driver Name").toString();
    final String driverEmail = (box.get("driverEmail") ?? "driver@example.com").toString();
    final String driverImage = (box.get("driverImage") ?? "").toString();
    final String driverAddress = (box.get("driverAddress") ??
        "ROSELANDS RESIDENTIAL HOME, CACKLE STREET, BREDE, RYE TN31 6EB")
        .toString();
    final String driverId = (box.get("driverId") ?? "01").toString();

    // Dynamic responsive dimensions using GetX
    final double hPad = (Get.width * 0.05).clamp(14.0, 28.0);
    final double titleSize = (Get.width * 0.052).clamp(18.0, 24.0);
    final double nameSize = (Get.width * 0.052).clamp(18.0, 24.0);
    final double bodySize = (Get.width * 0.032).clamp(11.5, 14.5);
    final double sectionTitleSize = (Get.width * 0.034).clamp(12.0, 15.0);
    final double avatarRadius = (Get.width * 0.12).clamp(38.0, 56.0);
    final double buttonHeight = (Get.height * 0.065).clamp(48.0, 60.0);

    return Scaffold(
      backgroundColor: const Color(0xFF00130D),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/settingsBackgroundPic.png",
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF00130D).withValues(alpha: 0.85),
                    const Color(0xFF001D14).withValues(alpha: 0.95),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Top Header Bar
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: hPad,
                    vertical: Get.height * 0.015,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "DRIVER PROFILE",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: titleSize,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          shadows: const [
                            Shadow(
                              color: Color(0xFF39FF14),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                        Get.toNamed(AppRoutes.settingsScreen) ;
                        },
                        icon: Container(
                          padding: EdgeInsets.all(Get.width * 0.02),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF0A2218),
                            border: Border.all(
                              color: AppColors.borderColor,
                              width: 1.5,
                            ),
                          ),
                          child: Icon(
                            Icons.settings_outlined,
                            color: AppColors.icon_color,
                            size: (Get.width * 0.05).clamp(18.0, 24.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Scrollable Body
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: hPad,
                      vertical: Get.height * 0.012,
                    ),
                    child: Column(
                      children: [
                        // Header Profile Card
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            vertical: Get.height * 0.028,
                            horizontal: hPad,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A2218).withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(Get.width * 0.05),
                            border: Border.all(
                              color: AppColors.btn1_borderColor.withValues(alpha: 0.6),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF39FF14).withValues(alpha: 0.15),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(Get.width * 0.008),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF39FF14), Color(0xFF2F8F46)],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF39FF14).withValues(alpha: 0.4),
                                      blurRadius: 15,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: avatarRadius,
                                  backgroundColor: const Color(0xFF00130D),
                                  backgroundImage: driverImage.isNotEmpty
                                      ? NetworkImage(driverImage)
                                      : const AssetImage("assets/images/profilePic.png")
                                  as ImageProvider,
                                  child: driverImage.isEmpty
                                      ? Icon(
                                    Icons.person,
                                    size: avatarRadius * 1.05,
                                    color: AppColors.icon_color,
                                  )
                                      : null,
                                ),
                              ),
                              SizedBox(height: Get.height * 0.016),
                              Text(
                                driverName.toUpperCase(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: nameSize,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              SizedBox(height: Get.height * 0.008),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Get.width * 0.036,
                                  vertical: Get.height * 0.005,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.btn1Color.withValues(alpha: 0.4),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColors.btn1_borderColor,
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  "DRIVER ID: #$driverId",
                                  style: TextStyle(
                                    color: AppColors.icon_color,
                                    fontWeight: FontWeight.bold,
                                    fontSize: bodySize,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                              SizedBox(height: Get.height * 0.014),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.location_on,
                                    color: AppColors.icon_color,
                                    size: (Get.width * 0.045).clamp(16.0, 22.0),
                                  ),
                                  SizedBox(width: Get.width * 0.015),
                                  Expanded(
                                    child: Text(
                                      driverAddress,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.85),
                                        fontWeight: FontWeight.w500,
                                        fontSize: bodySize,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: Get.height * 0.024),

                        // Personal Information Section
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "PERSONAL INFORMATION",
                            style: TextStyle(
                              color: const Color(0xFF6DFF82),
                              fontSize: sectionTitleSize,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                        SizedBox(height: Get.height * 0.012),

                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A2218).withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(Get.width * 0.04),
                            border: Border.all(
                              color: AppColors.borderColor.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              ProfileText(
                                icon: Icons.person_outline,
                                txt1: "FULL NAME",
                                txt2: driverName,
                              ),
                              const Divider(color: Colors.white10, height: 1),
                              ProfileText(
                                icon: Icons.email_outlined,
                                txt1: "EMAIL",
                                txt2: driverEmail,
                              ),
                              const Divider(color: Colors.white10, height: 1),
                              ProfileText(
                                icon: Icons.map_outlined,
                                txt1: "ADDRESS",
                                txt2: driverAddress,
                              ),
                              const Divider(color: Colors.white10, height: 1),
                              const ProfileText(
                                icon: Icons.calendar_today_outlined,
                                txt1: "JOINING DATE",
                                txt2: "05-08-2026",
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: Get.height * 0.024),

                        // Vehicle Information Section
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "VEHICLE INFORMATION",
                            style: TextStyle(
                              color: const Color(0xFF6DFF82),
                              fontSize: sectionTitleSize,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                        SizedBox(height: Get.height * 0.012),

                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A2218).withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(Get.width * 0.04),
                            border: Border.all(
                              color: AppColors.borderColor.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: const Column(
                            children: [
                              ProfileText(
                                icon: Icons.directions_car_outlined,
                                txt1: "ALLOTTED VEHICLE",
                                txt2: "SALOON",
                              ),
                              Divider(color: Colors.white10, height: 1),
                              ProfileText(
                                icon: Icons.local_taxi_outlined,
                                txt1: "CURRENT VEHICLE",
                                txt2: "SALOON",
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: Get.height * 0.028),

                        // Action Button
                        SizedBox(
                          width: double.infinity,
                          height: buttonHeight,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Get.snackbar(
                                "Document",
                                "Driver Documents View",
                                backgroundColor: const Color(0xFF0A2218),
                                colorText: Colors.white,
                                borderColor: AppColors.btn1_borderColor,
                                borderWidth: 1,
                                icon: Icon(
                                    Icons.file_present,
                                    color: AppColors.icon_color,
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.description_outlined,
                              color: AppColors.icon_color,
                              size: (Get.width * 0.055).clamp(20.0, 26.0),
                            ),
                            label: Text(
                              "VIEW DOCUMENT",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: (Get.width * 0.038).clamp(13.5, 17.0),
                                letterSpacing: 1.1,
                                color: const Color(0xFF6FED25),
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFF0A2218).withValues(alpha: 0.7),
                              side: BorderSide(
                                color: AppColors.btn1_borderColor,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(Get.width * 0.035),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: Get.height * 0.035),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}