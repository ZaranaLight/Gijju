import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/theme_controller.dart';
import 'package:gijuu/utills/dimensions.dart';


class ThemeChange extends StatefulWidget {

  @override
  _ThemeChangeState createState() => _ThemeChangeState();
}

class _ThemeChangeState extends State<ThemeChange> with SingleTickerProviderStateMixin  {
  GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();
  bool change = false;

  @override
  void initState() {
    super.initState();

  }
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  GetBuilder<ThemeController> (builder: (themeController){
      return Scaffold(
          key: _scaffoldKey,
          appBar: AppBar(
            elevation: 2,
            iconTheme:Theme.of(context).iconTheme ,
            backgroundColor: Theme.of(context).backgroundColor,
            title: Text('Terms of Service',
              style: TextStyle(
                fontSize: Dimensions.PADDING_SIZE_LARGE,
                color: Theme.of(context).hintColor,
              ),
            ),
          ),
          body: Container(
            padding: EdgeInsets.only(left: 0,right: 0),
            child:
                Column(
                  children: [
                    InkWell(
                      onTap:() => themeController.setTheme("dark"),
                      child: Container(
                        height: MediaQuery.of(context).size.height/6 ,
                        width: MediaQuery.of(context).size.width ,
                        color: Colors.grey,
                      ),
                    ),
                    InkWell(
                      onTap:() => themeController.setTheme("light"),
                      child: Container(
                        height: MediaQuery.of(context).size.height/6 ,
                        width: MediaQuery.of(context).size.width ,
                        color: Colors.white12,
                      ),
                    ),
                    InkWell(
                      onTap:() => themeController.setTheme("darkBlue"),
                      child: Container(
                        height: MediaQuery.of(context).size.height/6 ,
                        width: MediaQuery.of(context).size.width ,
                        color: Colors.blue[100],
                      ),
                    ),
                  ],
                ),
                    // FlutterSwitch(
                    //   width: 55.0,
                    //   height: 30.0,
                    //   activeText:"",
                    //   inactiveText:"" ,
                    //   inactiveColor: Color(0xffB7B7B7),
                    //   activeColor: Color(0xff8ABB2A),
                    //   borderRadius: 30.0,
                    //   toggleSize: 20.0,
                    //   value: themeController.darkTheme ? true : false ,
                    //   showOnOff: true,
                    //   onToggle: (val) {
                    //       themeController.toggleTheme();
                    //   },
                    // ),
          )
      );
    });
  }
}


