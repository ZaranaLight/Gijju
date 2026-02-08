import 'dart:ffi';

class AppConstants {

  static const String APP_NAME = 'Test App 2';
  static const double APP_VERSION = 2.0;
  static const String THEME = 'theme';
  static const String INTRO = 'intro';

  static const String BASE_URL = 'https://apps.lightinfotech.in';
  static const String API_URl = BASE_URL+'/api/v1';
  static const String IMAGE_BASE_URL = BASE_URL+'/upload/';
  static const String PACKAGE_NAME = 'dailymeme.funnymemes.memeapp';
  static const String GET_APP_SETTINGS = '/get-app-settings/'+PACKAGE_NAME;
  static const String GET_APP_CATEGORY = '/get-app-category/'+PACKAGE_NAME;
  static const String GET_POST_BY_CATEGORY = '/get-posts-by-category/'+PACKAGE_NAME;
  static const String LIKE_POST = '/like-post-app/'+PACKAGE_NAME;
  static const String GET_LIKED_POSTS = '/get-liked-posts/'+PACKAGE_NAME;

  static const String LANGUAGE_CODE = 'language_code';
  static const String TOKEN = 'multivendor_token';



}