import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/controllers/user_controller.dart';
import 'package:nexus_driver_appclone/logIn_screen.dart';

import '../colors.dart';
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}


void AutModBotmsheet(BuildContext context,Usercontroller usercontroller){
  // Usercontroller usercontroller = Get.put(Usercontroller()) ;
  // List<String> tokensList = ["1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16"];
  showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context){
        return Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 20,
            ),
            child: Column(
              children: [

                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  width: double.infinity,
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    onTap: (){},
                    maxLines: null,
                    minLines: null,
                    expands: true,
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      constraints: BoxConstraints(
                        maxHeight: 200,
                      ),
                      contentPadding: EdgeInsets.zero,
                      fillColor: Colors.grey,
                      hintText: "Search driver......",
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Icon(
                          Icons.search,
                          color: Colors.purple,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Expanded(
                  child: Obx(() {
                    final drivers = usercontroller.user.value?.drivers;

                    if (drivers == null || drivers.isEmpty) {
                      return Center(child: const Text("No drivers found"));
                    }
                    return ListView.builder(
                      itemCount: drivers.length,
                      itemBuilder: (context, index) {
                        final driver = drivers[index] ;
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(
                            vertical: 5 ,
                          ),
                          child: ListTile(
                            // onTap: () {Get.toNamed(AppRoutes.profileScreen) ;
                            // },
                            title: Text(driver.username ?? "No Username"),
                          ),

                        ) ;
                      },
                    ) ;
                  },
                  ),
                ),
              ],
            ),
          ),
        );
      }
  );
}

class _ProfileViewState extends State<ProfileView> {
  final Usercontroller usercontroller = Get.find() ;
  final TextEditingController idcontroller = TextEditingController() ;

  @override
  void dispose() {
    idcontroller.dispose() ;
    super.dispose ;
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
              color: Colors.black.withOpacity(0.30),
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
                        width: 300,
                        fit: BoxFit.contain,
                      ),

                      SizedBox(
                        height: 85,
                      ),

                      // ================= AUTHENTICATION TOKEN =================
                      Container(
                        height: 68,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: btn1_borderColor,
                          )
                        ),
                        width: double.infinity,
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          controller: idcontroller,
                          onTap: (){},
                          maxLines: null,
                          minLines: null,
                          expands: true,
                          style: TextStyle(
                            color: btn1_txtColor,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            constraints: BoxConstraints(maxHeight: 200),
                            // contentPadding: EdgeInsets.zero,
                            fillColor: btn1Color,
                            hintText: "Authentication Token",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            hintStyle: TextStyle(
                              fontSize: 18,
                              color: btn1_txtColor,
                              fontWeight: FontWeight.w600,
                            ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 180),
                              child: Icon(
                                Icons.shield_outlined,
                                color: btn1_txtColor,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(
                        height: 25,
                      ),
                      // ================= AUTHENTICATE =================
                      SizedBox(
                        width: double.infinity,
                        height: 68,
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

                              // 3. Open BottomSheet only if data is successfully fetched
                              if (usercontroller.user.value != null && usercontroller.user.value!.drivers != null) {
                                AutModBotmsheet(context, usercontroller);
                              } else {
                                Get.snackbar(
                                  "Notice",
                                  "No drivers found for this ID",
                                  backgroundColor: Colors.orange,
                                  colorText: Colors.white,
                                );
                              }
                            } else {
                              Get.snackbar(
                                "Error",
                                "Please enter a valid numeric ID",
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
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
                              : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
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
