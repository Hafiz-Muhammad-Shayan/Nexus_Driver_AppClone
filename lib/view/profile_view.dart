import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/controllers/user_controller.dart';
import 'package:nexus_driver_appclone/snackBars/apiSnackbar.dart';

import '../AppColors/colors.dart';
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();

}
void autModBotmsheet(BuildContext context, Usercontroller usercontroller) {
  final RxString searchQuery = ''.obs;
  final box = Hive.box("myBox");

  showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.60,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF162219),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              border: Border.all(
                color: AppColors.btn1_borderColor.withValues(alpha: 0.5),
                width: 1.5,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
              child: Column(
                children: [
                  // Top Drag handle indicator
                  Container(
                    width: 45,
                    height: 5,
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: Colors.white38,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  // Search Driver Field matching profile screen style
                  Container(
                    height: 53,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: AppColors.btn1_borderColor,
                      ),
                    ),
                    width: double.infinity,
                    child: TextFormField(
                      onChanged: (val) => searchQuery.value = val.toLowerCase(),
                      style: TextStyle(
                        color: AppColors.btn1_txtColor,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.btn1Color,
                        hintText: "Search driver...",
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        hintStyle: TextStyle(
                          fontSize: 16,
                          color: AppColors.btn1_txtColor.withValues(alpha: 0.7),
                          fontWeight: FontWeight.w500,
                        ),
                        prefixIcon: const Padding(
                          padding: EdgeInsets.only(left: 15, right: 10),
                          child: Icon(
                            Icons.search,
                            color: Color(0xFF63D66D),
                            size: 26,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Drivers list matching profile view theme
                  Expanded(
                    child: Obx(() {
                      final drivers = usercontroller.user.value?.drivers;

                      if (drivers == null || drivers.isEmpty) {
                        return const Center(
                          child: Text(
                            "No drivers found",
                            style: TextStyle(color: Colors.white70, fontSize: 16),
                          ),
                        );
                      }

                      final filteredDrivers = drivers.where((d) {
                        final name = (d.username ?? d.name ?? '').toLowerCase();
                        final mobile = (d.mobile ?? '').toLowerCase();
                        final query = searchQuery.value;
                        return name.contains(query) || mobile.contains(query);
                      }).toList();

                      if (filteredDrivers.isEmpty) {
                        return const Center(
                          child: Text(
                            "No matching drivers found",
                            style: TextStyle(color: Colors.white70, fontSize: 16),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: filteredDrivers.length,
                        itemBuilder: (context, index) {
                          final driver = filteredDrivers[index];
                          return Card(
                            color: const Color(0xFF202E24),
                            elevation: 3,
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: AppColors.btn1_borderColor.withValues(alpha: 0.35),
                              ),
                            ),
                            child: ListTile(
                              onTap: () {
                                box.put("driverName", "${driver.username}");
                                box.put("driverEmail", "${driver.email}");
                                box.put("driverImage", "${driver.image}");
                                box.put("driverAddress", "${driver.address}");
                                box.put("driverId", driver.id);
                                Get.offNamed(AppRoutes.loginScreen);

                              },
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              leading: CircleAvatar(
                                backgroundColor: AppColors.btn1Color,
                                child: const Icon(
                                  Icons.person_outline,
                                  color: Color(0xFF63D66D),
                                ),
                              ),
                              title: Text(
                                driver.username ?? driver.name ?? "No Username",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: driver.mobile != null && driver.mobile!.isNotEmpty
                                  ? Text(
                                      driver.mobile!,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                      ),
                                    )
                                  : null,
                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                                color: Color(0xFF63D66D),
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        );
      },
  );
}

class _ProfileViewState extends State<ProfileView> {
  final Usercontroller usercontroller = Get.find() ;
  final TextEditingController idcontroller = TextEditingController() ;

  @override
  void dispose() {
    idcontroller.dispose() ;
    super.dispose() ;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // ================= BACKGROUND =================
          Positioned.fill(
            child: Image.asset(
              "assets/images/background_image.jpg",
              fit: BoxFit.cover,
            ),
          ),

          // Dark overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.60),
            ),
          ),

          SafeArea(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 1,
              width: MediaQuery.of(context).size.width * 1,

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      SizedBox(
                          height: 100,
                      ),

                      // ================= LOGO =================
                      Image.asset(
                        "assets/images/cabFlow_logo.png",
                        width: Get.width * 0.8,
                        fit: BoxFit.contain,
                      ),

                      SizedBox(
                        height: Get.height * 0.1,
                      ),

                      // ================= AUTHENTICATION TOKEN =================
                      Container(
                        height: Get.height * 0.07,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: AppColors.btn1_borderColor,
                          )
                        ),
                        width: double.infinity,
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          controller: idcontroller,
                          cursorColor: Color(0xFF39FF14).withOpacity(0.5),
                          onTap: (){},
                          maxLines: null,
                          minLines: null,
                          expands: true,
                          style: TextStyle(
                            color: AppColors.btn1_txtColor,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            constraints: BoxConstraints(maxHeight: 200),
                            // contentPadding: EdgeInsets.zero,
                            fillColor: AppColors.btn1Color,
                            hintText: "Authentication Token",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            hintStyle: TextStyle(
                              fontSize: 18,
                              color: AppColors.btn1_txtColor,
                              fontWeight: FontWeight.w600,
                            ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Icon(
                                Icons.shield_outlined,
                                color: AppColors.btn1_txtColor,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(
                        height: Get.height * 0.02,
                      ),
                      // ================= AUTHENTICATE =================
                      SizedBox(
                        width: double.infinity,
                        height: Get.height * 0.07,
                        child: OutlinedButton(
                          onPressed: usercontroller.isLoading.value
                              ? null // Disable button while loading
                              : () async {
                            String textId = idcontroller.text.trim();

                            // 1. Safe parsing check to avoid FormatException
                            if (textId.isNotEmpty && int.tryParse(textId) != null) {
                              int id = int.parse(textId);

                              // 2. Await to wait for API response completely
                              await usercontroller.getUser(id);

                              if (!context.mounted) return;

                              // 3. Open BottomSheet only if data is successfully fetched
                              if (usercontroller.user.value != null && usercontroller.user.value!.drivers != null) {
                                autModBotmsheet(context, usercontroller);
                              } else {
                                Get.snackbar(
                                  "Notice",
                                  "No drivers found for this ID",
                                  backgroundColor: Colors.orange,
                                  colorText: Colors.white,
                                );
                              }
                            } else {
                              Apisnackbar.showApiSnackbar("Error","Please enter a valid numeric ID", ) ;
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF63D66D),

                            side: const BorderSide(
                              color: Color(0xFF63D66D),
                              width: 1.5,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: usercontroller.isLoading.value
                              ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                              : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.account_circle_outlined,
                                size: 31,
                              ),

                              SizedBox(
                                width: 15,
                              ),

                              Text(
                                'Authenticate',
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Spacer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
