import 'package:get/get.dart';
import 'package:gijuu/screen/post_like_gridview.dart';
import 'package:gijuu/screen/themechange.dart';
import 'package:gijuu/widgets/tabbar.dart';
import 'package:gijuu/screen/like.dart';
import 'package:gijuu/screen/post.dart';
import 'package:gijuu/screen/privacy.dart';
import 'package:gijuu/screen/splach.dart';
import 'package:gijuu/screen/term.dart';


class RouteHelper {
  static const String splash = '/splash';
  static const String themechange = '/themechange';
  static const String termcondition = '/termcondition';
  static const String privacy = '/privacy';
  static const String like = '/like';
  static const String array = '/array';
  static const String postlikeView = '/postlikeView';
  static const String tabbar = '/tabbar';


  static String getSplashRoute(double appVersion) => '$splash?id=$appVersion';
  static String getThemeChangeRought() =>'$themechange';
  static String getTermconditionRought() => '$termcondition';
  static String getPrivacyRought() => '$privacy';
  static String getLikeRought() => '$like';
  static String getArrayRought(int id) =>'$array?id=$id';
  static String getPostlikeViewRought() =>'$postlikeView';
  static String getTabBarRought( ) =>'$tabbar';

  static List<GetPage> routes = [
    GetPage(name: splash, page: () => SplashScreen(appVersion: Get.parameters['id'] == 'null' ? null : Get.parameters['id'])),
    GetPage(name: themechange, page: () => ThemeChange()),
    GetPage(name: termcondition, page: () => TermAndCondition()),
    GetPage(name: privacy, page: () => Privacy()),
    GetPage(name: like, page: () => Like()),
    GetPage(name: array, page: () => arrayWidget(category: Get.parameters['id'] != null ?int.parse(Get.parameters['id']!):0,)),
    GetPage(name: postlikeView, page: () => PostlikeView()),
    GetPage(name: tabbar, page: () => TabbarScreen()),
  ];
}