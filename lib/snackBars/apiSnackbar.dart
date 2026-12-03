
import 'package:flutter/material.dart';
import 'package:get/get.dart';

 class Apisnackbar {
  static void showApiSnackbar(String title, String message, {bool isError = true}) {
     Get.snackbar(
       title,
       message,
       snackPosition: SnackPosition.TOP,
       backgroundColor: isError ? const Color(0xFF2B0909) : const Color(0xFF001611),
       colorText: Colors.white,
       borderColor: isError ? Colors.redAccent : const Color(0xFF39FF14),
       borderWidth: 1.5,
       margin: const EdgeInsets.all(16),
       borderRadius: 12,
       icon: Icon(
         isError ? Icons.error_outline : Icons.check_circle_outline,
         color: isError ? Colors.redAccent : const Color(0xFF39FF14),
       ),
       duration: const Duration(seconds: 3),
     );
   }
 }
