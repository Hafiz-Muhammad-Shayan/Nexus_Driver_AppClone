import 'package:flutter/material.dart';
import 'package:nexus_driver_appclone/AppColors/colors.dart';
import 'package:nexus_driver_appclone/api_services/ntg.dart';
import 'package:nexus_driver_appclone/view/dashBoardView.dart';
import 'package:nexus_driver_appclone/mainNavigatorView.dart';
import 'package:hive/hive.dart';
class RegistToken extends StatefulWidget {
  const RegistToken({super.key});

  @override
  State<RegistToken> createState() => _RegistTokenState();
}

class _RegistTokenState extends State<RegistToken> {
  final box = Hive.box("myBox");
  TextEditingController ntgController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/NTG_backImg.png",
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.10),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 200,left: 20,right: 20),
            child: Column(
              children: [
                Text(
                    "Please Enter the",
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontSize:  20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                    "Register Token Number",
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,

                  ),
                ),

                SizedBox(
                  height: 30,
                ),

                Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color:  Color(0xCC001611),
                    borderRadius: BorderRadius.circular(18),

                    border: Border.all(
                      color:  borderColor,
                      width: 1.5,
                    ),

                    boxShadow: [
                      BoxShadow(
                        color:  Color(0xFF39FF14).withOpacity(0.25),
                        blurRadius: 14,
                        spreadRadius: 1,
                      ),
                    ],
                  ),

                  child: TextFormField(
                    controller: ntgController,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),

                    cursorColor: Color(0xFF39FF14),

                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'NTG 00',
                      hintStyle: TextStyle(
                        color: Color(0xFFBDBDBD),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),

                      prefixIcon: Container(
                        margin:  EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xFF39FF14),
                            width: 1.5,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color:  Color(0xFF39FF14).withOpacity(0.25),
                              blurRadius: 8,
                            ),
                          ],
                        ),

                        child: Icon(
                          Icons.credit_card,
                          color: icon_color,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: 10,
                ),

                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      InkWell(
                        child: Text(
                            "Forgot Token Number?",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF39FF14),
                        ),
                        ),
                        onTap: (){},
                      ),
                      Spacer(),
                      InkWell(
                        child: Text(
                            "ASK ADMIN ?",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF39FF14),
                          ),
                        ),
                        onTap: (){

                        },
                      ),


                    ],
                  ),
                ),

                SizedBox(
                  height: 50,
                ),

                InkWell(
                  onTap: () async{
                    int id = box.get("driverId") ?? 0 ;
                    // box.put('isLogin', true);
                    String ntgToken = ntgController.text.trim() ;
                    if (ntgToken.isNotEmpty) {
                      await Ntg.ntgVerification(id: id, ntgToken: ntgToken) ;
                      print("\n $id \n $ntgToken \n") ;
                    } else if (ntgToken.isEmpty){
                    }



                  },
                  child: Container(
                    height: 50,
                    width: 280,
                    child: Center(
                        child: Text(
                            "Confirm",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        )),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF32E312),
                          Color(0xFF10B936),
                          Color(0xFF006B24),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      border: Border.all(
                          color: Colors.transparent,),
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
