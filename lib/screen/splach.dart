import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:gijuu/controller/tabber_controller.dart';
import 'package:gijuu/helper/route_helper.dart';
import 'package:gijuu/utills/images.dart';
import 'package:gijuu/widgets/custom_snackbar.dart';

class SplashScreen extends StatefulWidget {
  final String? appVersion;
  SplashScreen({this.appVersion});
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  var androidInfo;
  get about => androidInfo;

  void _getAppSetting() async{
    //Device Id Print
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    print('Running on ${androidInfo.id}');

    //Api
    print("**** API 1 ****");
    Get.find<ComanController>().getAppSetting(androidInfo.id.toString()).then((status) async {
      if (status.isSuccess) {
        String _token = status.message.substring(status.message.length);
        debugPrint('SucessFull : ');
        Get.offNamed(RouteHelper.getTabBarRought());
      }else {
        debugPrint('Invalid: ');
        print(status.message);
        showCustomSnackBar(status.message,context);
      }
    });
  }


  @override
  void initState() {
    super.initState();
    Timer(
        Duration(seconds: 03), () async {
          _getAppSetting();
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      body: Center(
        child: Container(
          height:MediaQuery.of(context).size.height/4,
          decoration:  BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  Images.spalshScreen
              ),
            ),
          ),
        ),
      ),
    );
  }
}
