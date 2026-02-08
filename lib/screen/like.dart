import 'dart:async';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:gijuu/helper/route_helper.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/utills/images.dart';
import 'package:gijuu/widgets/gridview_like.dart';


class Like extends StatefulWidget {
  @override
  _LikeState createState() => _LikeState();
}

class _LikeState extends State<Like> {
  GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();

  @override

  void _getlikepostSetting() async{
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

    print("**** API 5 ****");
    Get.find<ComanController>().likegetpost(androidInfo.id.toString());
  }
  void initState() {
    _getlikepostSetting();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ComanController> (builder: (comanController)
    {
      return Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          elevation: 2,
          iconTheme: Theme.of(context).iconTheme,
          backgroundColor: Theme.of(context).backgroundColor,
          title: Text("લાઈક કરેલી પોસ્ટ",
            style: TextStyle(
              fontSize: Dimensions.PADDING_SIZE_LARGE,
              color: Theme.of(context).hintColor,
            ),
          ),
        ),
        body: GridViewLIke(
          onTap: () =>
          {
            Get.toNamed(RouteHelper.array)
          },
          // category: comanController.getpostlike,
          image: Images.scr2,
        ),
      );
    });
  }
}
