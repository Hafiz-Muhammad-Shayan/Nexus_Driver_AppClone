

import 'package:dio/dio.dart';
import 'package:nexus_driver_appclone/snackBars/apiSnackbar.dart';

class AuthenticateDrivers {
  final Dio dio = Dio(BaseOptions(baseUrl: "http://158.220.92.206:5000"));

  Future<Response?> getUser(int id) async {
    final String url = "/api/drivers/company/$id";
    try {
      Response response = await dio.get(url);

      if (response.statusCode == 200) {
        return response;
      } else {
        Apisnackbar.showApiSnackbar("Alert (${response.statusCode})", "Could not fetch user data.");
        return null;
      }
    } on DioException catch (e) {
      int? code = e.response?.statusCode;
      String msg = e.response?.data?['message'] ?? "Failed to load user profile";
      Apisnackbar.showApiSnackbar("Error ${code ?? ''}", msg);
      return null;
    }
  }
}