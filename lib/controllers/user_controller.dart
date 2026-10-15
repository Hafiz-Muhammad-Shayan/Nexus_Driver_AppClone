
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/api_services/api_services.dart';
import 'package:nexus_driver_appclone/models/drivers_model.dart';

class Usercontroller extends GetxController {

  ApiServices apiServices = ApiServices() ;

  Rxn<drivers_model> user = Rxn<drivers_model>() ;

  RxBool isLoading = false.obs;

  Future<void> getUser (int id) async {

    try {
      isLoading.value = true;

      final response = await apiServices.getUser(id);
      // print(response.statusCode);

      if (response.statusCode == 200) {
        user.value = drivers_model.fromJson(response.data);
      }

    }catch (e){
      print("error = $e") ;
    } finally {
      isLoading.value = false;
    }
  }

}