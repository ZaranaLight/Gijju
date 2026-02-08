import 'package:get/get.dart';
import 'package:gijuu/utills/config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController implements GetxService {
  final SharedPreferences sharedPreferences;

  ThemeController({required this.sharedPreferences}) {
    // _loadCurrentTheme();
    _loadCurrentTheme();
  }

  bool _darkTheme = false;
  String _themename = "light";

  bool get darkTheme => _darkTheme;
  String get themename => _themename;

  // Dark & Light Mode

  // void toggleTheme() {
  //   _darkTheme = !_darkTheme;
  //   // _blueTheme = !_blueTheme;
  //   sharedPreferences.setBool(AppConstants.THEME, _darkTheme);
  //   update();
  // }

  void setTheme(String theme) {
    _themename  = theme;
    sharedPreferences.setString(AppConstants.THEME, themename);
    update();
  }

  // void _loadCurrentTheme() async {
  //   _darkTheme = sharedPreferences.getBool(AppConstants.THEME) ?? false;
  //   update();
  // }

  void _loadCurrentTheme() async {
    _themename = (sharedPreferences.getString(AppConstants.THEME) ?? false) as String;
    update();
  }
}

