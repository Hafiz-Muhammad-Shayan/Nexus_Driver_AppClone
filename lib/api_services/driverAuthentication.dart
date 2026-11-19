
import 'package:dio/dio.dart';

class ApiServices {

  final Dio dio = Dio(BaseOptions(baseUrl: "http://158.220.92.206:5000")) ;

  Future<Response> getUser (int id) async {
    final String url = "/api/drivers/company/$id"  ;
    Response response = await dio.get(
      url,
    );
    return response ;
  }
}