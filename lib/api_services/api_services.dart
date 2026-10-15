
import 'package:dio/dio.dart';

class ApiServices {

  final Dio dio = Dio() ;

  Future<Response> getUser (int id) async {
    Response response = await dio.get(
      "http://158.220.92.206:5000/api/drivers/company/$id" ,
    );
    return response ;
  }
}