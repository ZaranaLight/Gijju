import 'package:gijuu/api/api_client.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:gijuu/controller/tabber_controller.dart';
import 'package:gijuu/controller/theme_controller.dart';
import 'package:gijuu/helper/coman_repo.dart';
import 'package:gijuu/utills/config.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';


init() async {
  // Core
  final sharedPreferences = await SharedPreferences.getInstance();
  Get.lazyPut(() => sharedPreferences);
  Get.lazyPut(() => ApiClient(appBaseUrl: AppConstants.API_URl, sharedPreferences: Get.find()));

  //Repository

  Get.lazyPut(() => ComanRepo(apiClient: Get.find(), sharedPreferences: Get.find()));
  Get.lazyPut(() => ThemeController(sharedPreferences: Get.find()));
  Get.lazyPut(() => TabBarController( sharedPreferences: Get.find(), authRepo: Get.find()));
  Get.lazyPut(() => ComanController(authRepo: Get.find()));
}
