import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/helper/route_helper.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/utills/images.dart';
import 'package:gijuu/utills/styles.dart';
import 'package:gijuu/utills/theme.dart';
import 'package:gijuu/widgets/headertitle.dart';
import 'package:share_plus/share_plus.dart';

drawer (BuildContext context){
  final String _content =
      'Gijju Post.';

  void _shareContent() {
    Share.share(_content);
  }
  return Drawer(
      backgroundColor: Theme.of(context).backgroundColor,
      child: Column(
        children: [
          DrawerHeader(
              child:Row(
                children: [
                  Container(
                      child: Image.asset(
                          Images.drawer+"logo.png",
                          height: 80, width: 85
                      ),
                    ),
                  SizedBox(
                    width: Dimensions.PADDING_SIZE_DEFAULT,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Gujju Gamad...',
                        style: TextStyle(
                          color:Theme.of(context).hintColor,
                          fontWeight:poppinsBlack.fontWeight,
                          fontSize: Dimensions.PADDING_SIZE_LARGE,
                        ),
                      ),
                      SizedBox(
                        height:Dimensions.PADDING_SIZE_SMALL,
                      ),
                      Text('Gujju gamadiyo app',
                        style: TextStyle(
                          color:Theme.of(context).dividerColor,
                          fontSize: Dimensions.PADDING_SIZE_DEFAULT,
                        ),
                      ),
                      Text('is photo sharing ap...',
                        style: TextStyle(
                          color:Theme.of(context).dividerColor,
                          fontSize: Dimensions.PADDING_SIZE_DEFAULT,
                        ),
                      )
                    ],
                  )
                ],
              )
          ),
          DrawerTitleWidget(
            icon: Icons.thumb_up_alt_outlined,
            size: Dimensions.Icon_Small_Size,
            color: Colors.red,
            value: "લાઈક કરેલી પોસ્ટ",
            onTap: ()=>{
              // Navigator.of(context).pop()
              Get.toNamed(RouteHelper.like
              )
            },
          ),
          Divider(
            height: Dimensions.PADDING_SIZE_LARGE,
            color:Theme.of(context).dividerColor,
          ),
          DrawerTitleWidget(
            icon: Icons.copy,
            size: Dimensions.Icon_Small_Size,
            color: Colors.blue,
            value: "Terms of Service",
            onTap: ()=>{
              Get.toNamed(RouteHelper.termcondition
              )
            },
          ),
          Divider(
              height: Dimensions.PADDING_SIZE_LARGE,
              color:Theme.of(context).dividerColor,
          ),
          DrawerTitleWidget(
            icon: Icons.copy,
            size: Dimensions.Icon_Small_Size,
            color: Colors.blue,
            value: "Privacy Policy",
            onTap: ()=>{
              Get.toNamed(RouteHelper.privacy)
            },
          ),
          Divider(
              height: Dimensions.PADDING_SIZE_LARGE,
              color:Theme.of(context).dividerColor,
          ),
          DrawerTitleWidget(
            icon: Icons.star,
            size: Dimensions.IconSize,
            color: Colors.amber,
            value: "રેટ કરો",
            onTap: ()=>{
              Navigator.of(context).pop(),
            },
          ),
          Divider(
              height: Dimensions.PADDING_SIZE_LARGE,
              color:Theme.of(context).dividerColor,
          ),
          DrawerTitleWidget(
            icon: Icons.share,
            size: Dimensions.IconSize,
            color: Colors.green,
            value: "શેર કરો",
            onTap: _shareContent,
          ),
          Divider(
              height: Dimensions.PADDING_SIZE_LARGE,
              color:Theme.of(context).dividerColor,
          ),
          DrawerTitleWidget(
            icon: Icons.settings,
            size: Dimensions.IconSize,
            color: Colors.purple,
            value: "થીમ ચેન્જ કરો",
            onTap: ()=>{
              Get.toNamed(RouteHelper.themechange
              )
            },
          ),
          Divider(
              height: Dimensions.PADDING_SIZE_LARGE,
              color:Theme.of(context).dividerColor,
          ),
        ],
      )
  );
}