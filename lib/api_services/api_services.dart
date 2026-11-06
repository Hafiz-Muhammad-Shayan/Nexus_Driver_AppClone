
import 'package:dio/dio.dart';

class ApiServices {

  final Dio dio = Dio() ;

  Future<Response> getUser (int id) async {
    final String url = "http://158.220.92.206:5000/api/drivers/company/$id"  ;
    Response response = await dio.get(
      url,
    );
    return response ;
  }
}