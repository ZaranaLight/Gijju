import 'package:get/get.dart';
import 'package:gijuu/api/api_client.dart';
import 'package:gijuu/utills/config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ComanRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  ComanRepo({required this.apiClient,required this.sharedPreferences});


  Future<Response> getAppSetting(String device) async {
    return await apiClient.postData(AppConstants.GET_APP_SETTINGS, {"device_id": device});
  }

  Future<Response> getPostCategory(int category, limit, offset) async {
    return await apiClient.postData(AppConstants.GET_POST_BY_CATEGORY, {"category": category,"limit":limit, "offset":offset});
  }

  Future<Response> getlikepost(String device,int post, category, app,) async {
    return await apiClient.postData(AppConstants.LIKE_POST, {"device_id": device,"post_id":post,"category_id": category, "app_id":app,});
  }

  Future<Response> likegetpost(String device) async {
    return await apiClient.postData(AppConstants.GET_LIKED_POSTS, {"device_id": device});
  }

  Future<Response> getAppCategory() async {
    return await apiClient.getData(AppConstants.GET_APP_CATEGORY);
  }

  Future<bool> saveUserToken(String token) async {
    apiClient.token = token;
    apiClient.updateHeader(token, sharedPreferences.getString(AppConstants.LANGUAGE_CODE));
    return await sharedPreferences.setString(AppConstants.TOKEN, token);
  }

}