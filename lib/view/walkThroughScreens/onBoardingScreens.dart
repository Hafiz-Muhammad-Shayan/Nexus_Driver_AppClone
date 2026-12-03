import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:nexus_driver_appclone/AppColors/colors.dart'; // Aapka color file
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/controllers/onBoardingController.dart';
import 'package:nexus_driver_appclone/view/logIn_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

void finishOnboarding() {
  final box = Hive.box("myBox"); // Ya jo box aap use kar rahe hain
  box.put('isFirstTime', false);
  // Hive flag save karein taaki dobara yeh screen na aaye
  Get.offAllNamed(AppRoutes.profileScreen);
}


class _OnboardingScreenState extends State<OnboardingScreen> {
  final box = Hive.box("myBox"); // Ya jo box aap use kar rahe hain
  Onboardingcontroller onBordingCntrol = Get.find();
  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {





    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image
          Positioned.fill(
            child: Image.asset(
              "assets/images/NTG_backImg.png",
              fit: BoxFit.cover,
            ),
          ),

          // 2. Dark Overlay for readability
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.40),
            ),
          ),

          // 3. PageView Content
          PageView.builder(
            controller: pageController,
            itemCount: onBordingCntrol.onBoardingData.length,
            onPageChanged: (index) {
              onBordingCntrol.currentIndex.value = index;
            },
            itemBuilder: (context, index) {
              var data = onBordingCntrol.onBoardingData[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Illustration Image with Container & Glow Effect
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xCC001611),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: const Color(0xFF39FF14).withOpacity(0.4),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF39FF14).withOpacity(0.15),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        data["image"]!,
                        height: 220,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Title
                    Text(
                      data["title"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),

                    // Description
                    Text(
                      data["desc"]!,
                      style: const TextStyle(
                        color: Color(0xFFBDBDBD),
                        fontSize: 15,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),

          // 4. Top Skip Button
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              child: Text(
                "Skip",
                style: TextStyle(
                  color: Color(0xFF39FF14),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                finishOnboarding() ;
              },
            ),
          ),

          // 5. Bottom Navigation & Indicators
          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Dots Indicator
                Obx(() => Row(
                  children: List.generate(
                    onBordingCntrol.onBoardingData.length,
                        (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 6),
                      width: onBordingCntrol.currentIndex.value == index ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: onBordingCntrol.currentIndex.value == index
                            ? const Color(0xFF39FF14)
                            : Colors.grey.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: onBordingCntrol.currentIndex.value == index
                            ? [
                          BoxShadow(
                            color: const Color(0xFF39FF14).withOpacity(0.6),
                            blurRadius: 8,
                          )
                        ]
                            : [],
                      ),
                    ),
                  ),
                )),

                // Next / Get Started Button
                SizedBox(
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      if (onBordingCntrol.currentIndex.value < onBordingCntrol.onBoardingData.length - 1) {
                        pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        finishOnboarding();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B936),
                      foregroundColor: Colors.white,
                      elevation: 8,
                      shadowColor: const Color(0xFF39FF14).withOpacity(0.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(
                          color: Color(0xFF6DFF82),
                          width: 1.2,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                    ),
                    child: Obx(() => Text(
                      onBordingCntrol.currentIndex.value == onBordingCntrol.onBoardingData.length - 1
                          ? "Get Started"
                          : "Next",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    )),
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