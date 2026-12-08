
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:nexus_driver_appclone/api_services/driverAuthentication.dart';
import 'package:nexus_driver_appclone/models/drivers_model.dart';

class Usercontroller extends GetxController {

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
  }

  AuthenticateDrivers apiServices = AuthenticateDrivers() ;

  Rxn<drivers_model> user = Rxn<drivers_model>() ;
  RxBool isLoading = false.obs;
  RxBool isHideTxt= true.obs;

  var currentLat = 0.0.obs;
  var currentLng = 0.0.obs;
  var hasCurrentLocation = false.obs;
  var zone = "".obs;
  // var isLoading = false.obs;

  Future<void> getCurrentLocation() async {

    //  1. WEB SAFETY CHECK: Agar app PC / Chrome browser par chal rahi hai,
    // toh Geolocator ko call mat karo warna woh internal Completer error dega!
    if (kIsWeb) {
      currentLat.value = 24.8607; // Default Karachi Center
      currentLng.value = 67.0011;
      hasCurrentLocation.value = true;

      Get.snackbar("Web Mode Notice", "Browser par GPS limitation ki wajah se default Karachi location set ki gayi hai.");
      print("Web Mode: Geolocator bypassed successfully, no crash!");
      return;
    }

    // 2. --- MOBILE (Android / iOS) KE LIYE ASLI CODE ---
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled() ;

    if (!serviceEnabled)  {
      Get.snackbar("Location Service", "Please enable location services");
      return ;
    }

    permission = await Geolocator.checkPermission() ;

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission() ;
      if (permission == LocationPermission.denied) {
        Get.snackbar("Location Permission", "Location permissions are denied");
        return ;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar("Location Permission", "Location permissions are permanently denied, we cannot request permissions.");
      return ;
    }


    try{
      isLoading.value = true ;
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high ,
      );
      currentLat.value = position.latitude ;
      currentLng.value = position.longitude ;
      hasCurrentLocation.value = true ;
      // Get.snackbar("Success", "Live Current Location Fetched!");
      print("Live Location -> Lat: ${currentLat.value}, Lng: ${currentLng.value}");
    } catch(e) {
      Get.snackbar("Error", "$e");
    } finally {
      isLoading.value = false ;
    }




  }

  Future<void> getUser (int id) async {

    try {
      isLoading.value = true;

      final response = await apiServices.getUser(id);
      print(id);

      if (response!.statusCode == 200) {
        user.value = drivers_model.fromJson(response!.data);
      }

    }catch (e){
      print("error = $e") ;
    } finally {
      isLoading.value = false;
    }
  }


  Future<String> getZoneCode(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        String? fullPostcode = placemarks.first.postalCode;

        if (fullPostcode != null && fullPostcode.isNotEmpty) {
          String zoneCode = fullPostcode.trim().split(' ').first.toUpperCase();
          zone.value = zoneCode ;
          print("============== $zoneCode =============");
          return zoneCode;

        }
      }
      return "UNKNOWN";
    } catch (e) {
      print("Postcode zone error: $e");
      return "UNKNOWN";
    }
  }

}