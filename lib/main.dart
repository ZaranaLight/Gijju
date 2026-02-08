import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gijuu/theme/dark_blue_theme.dart';
import 'package:gijuu/theme/dark_theme.dart';
import 'package:gijuu/theme/light_theme.dart';
import 'package:gijuu/theme/dark_blue_theme.dart';
import 'package:gijuu/utills/config.dart';
import 'helper/route_helper.dart';
import 'controller/theme_controller.dart';
import 'helper/get_di.dart' as di;
import 'package:get/get.dart';
Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  print("=====================_route _route=================================");
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key,}) : super(key: key);

   themeset(String theme) {
    switch (theme) {
      case "light":
        return light;
        break;
      case "dark":
        return dark;
        break;
      case "darkblue":
        return darkBlue;
        break;
    }
  }


  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return GetBuilder<ThemeController>(builder: (themeController) {
      return (GetPlatform.isWeb) ? SizedBox() : GetMaterialApp(
        title: AppConstants.APP_NAME,
        debugShowCheckedModeBanner: false,
        navigatorKey: Get.key,
        scrollBehavior: MaterialScrollBehavior(),
        //theme: themeController. darkTheme ? dark : light ,
        theme: themeset(themeController.themename),
        locale: Locale("en", "US"),
        fallbackLocale:  Locale("en", "US"),
        initialRoute: RouteHelper.getSplashRoute(AppConstants.APP_VERSION),
        getPages: RouteHelper.routes,
        defaultTransition: Transition.rightToLeft,
        transitionDuration: Duration(milliseconds: 500),
      );
    });
  }
}
