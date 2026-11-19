import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:nexus_driver_appclone/AppColors/colors.dart'; // Aapka color file
import 'package:nexus_driver_appclone/logIn_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    PageController pageController = PageController();
    var currentIndex = 0.obs;
    final box = Hive.box("myBox"); // Ya jo box aap use kar rahe hain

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

    // void finishOnboarding() {
    //   // Hive flag save karein taaki dobara yeh screen na aaye
    //   box.put('isFirstTime', false);
    //   Get.offAll(() => const LoginScreen());
    // }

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

          // 3. Top Skip Button
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              onPressed: finishOnboarding,
              child: const Text(
                "Skip",
                style: TextStyle(
                  color: Color(0xFF39FF14),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // 4. PageView Content
          PageView.builder(
            controller: pageController,
            itemCount: onBoardingData.length,
            onPageChanged: (index) {
              currentIndex.value = index;
            },
            itemBuilder: (context, index) {
              var data = onBoardingData[index];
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
                    onBoardingData.length,
                        (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 6),
                      width: currentIndex.value == index ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: currentIndex.value == index
                            ? const Color(0xFF39FF14)
                            : Colors.grey.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: currentIndex.value == index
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
                      if (currentIndex.value < onBoardingData.length - 1) {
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
                      currentIndex.value == onBoardingData.length - 1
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