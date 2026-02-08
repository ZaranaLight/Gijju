import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:gijuu/helper/coman_repo.dart';
import 'package:gijuu/utills/images.dart';
import 'package:gijuu/widgets/gridview.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TabBarController extends GetxController implements GetxService {
   final SharedPreferences sharedPreferences;
   final ComanRepo authRepo;

  TabBarController({required this.sharedPreferences,required this.authRepo});

  // Create variable
  List<Widget> _tablist = [];
  List<Widget> _screenlist = [];
  List< dynamic> _appcategory = [];

  List<Widget> get tablist => _tablist;
  List<Widget> get screenlist => _screenlist;
  List< dynamic> get appcategory => _appcategory;


   Future<void> getAppCategory() async {
     Response response = await authRepo.getAppCategory();
     if (response.statusCode == 200) {
       print("====getUserDetails====");
       // print(response.body);
       _appcategory = response.body["data"];
       var coman = Get.find<ComanController>();
        for (var i = 0; i < _appcategory.length; i++) {
          _tablist.add(Tab(text: _appcategory[i]["name"],));
          _screenlist.add(
            GridViews(
              onTap: ()=> {
                // Get.toNamed(RouteHelper.array),
              },
              image: Images.home,
              category: _appcategory[i]["id"],
              limit: 10,
              comanController: coman,
            ),
          );
        };
        update();
     }
   }
}
