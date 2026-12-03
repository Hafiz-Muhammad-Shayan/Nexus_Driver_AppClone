
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:nexus_driver_appclone/AppRoutes/appRoutes.dart';
import 'package:nexus_driver_appclone/snackBars/apiSnackbar.dart';

class Ntg {
  static final _dio = Dio(
    BaseOptions(
      baseUrl: "http://158.220.92.206:5000",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static Future<bool> ntgVerification({
    required int id ,
    required String ntgToken ,
  }) async{
    try{
      final response = await _dio.post(
        "/api/drivers/verifytoken" ,
        data: {
          "id" : id ,
          "driver_access_token" : ntgToken ,
        }
      );


      if (response.statusCode == 200){
        // 1. Agar status code 200 hai (Success)
        print("NTG Verification Success: ${response.data}");

        // 2. Hive me flags save karein (navigation se pehle)
        final box = Hive.box("myBox");
        box.put("isLogin", true);
        box.put("ntgCompleted", true);


        Apisnackbar.showApiSnackbar("Success", "Login Successful!", isError: false);
        Get.offAllNamed(AppRoutes.dashBoardScreen) ;
        return true ;
      }
      // Agar 200 ke ilawa koi aur 2xx code aaye (e.g., 201, 204)
      else {
        Apisnackbar.showApiSnackbar(
          "Notice (${response.statusCode})",
          response.data['message'] ?? "Unexpected response from server",
        );
        return false;
      }

    }on DioException catch (e) {
      // 2. Jab server 400, 401, 404, 500 bhejta hai toh Dio yahan aata hai
      int? statusCode = e.response?.statusCode;

      // Server ke response se error message nikalna (agar backend 'message' ya 'error' bhej raha hai)
      String errorMessage = "Something went wrong";
      if (e.response?.data != null && e.response?.data is Map) {
        errorMessage = e.response?.data['message'] ??
            e.response?.data['error'] ??
            "Request failed";
      } else if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = "Connection timed out. Check your internet.";
      } else if (e.type == DioExceptionType.connectionError) {
        errorMessage = "No internet or server unreachable.";
      }

      // Status code ke hisab se Snackbar show karna
      if (statusCode != null) {
        Apisnackbar.showApiSnackbar("Error $statusCode", errorMessage);
      } else {
        Apisnackbar.showApiSnackbar("Network Error", errorMessage);
      }

      print("Server Error [$statusCode]: ${e.response?.data}");
      return false;
    }catch (e) {
      Apisnackbar.showApiSnackbar("Error", "An unexpected error occurred: $e");
      return false;
    }

  }
}