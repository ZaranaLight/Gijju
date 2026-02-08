import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/tabber_controller.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/utills/styles.dart';
import 'package:gijuu/widgets/drawer.dart';


class TabbarScreen extends StatefulWidget {
  @override
  _TabbarScreenState createState() => _TabbarScreenState();
}

class _TabbarScreenState extends State<TabbarScreen> with SingleTickerProviderStateMixin  {
  GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();
   TabController? _tabController;

  getAppCategory() async {
    print("**** Api 2 ****");
    await Get.find<TabBarController>().getAppCategory();
    _tabController = TabController(vsync: this, length:Get.find<TabBarController>().tablist.length);
  }
  @override
  void initState() {
    super.initState();
    getAppCategory();
  }


  @override
  void dispose() {
    _tabController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TabBarController> (builder: (tabBarController) {
      return  Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          elevation: 2,
          iconTheme:Theme.of(context).iconTheme ,
          backgroundColor: Theme.of(context).backgroundColor,
          title: Text("Gujju Gamdiyo",
            style: TextStyle(
              fontSize: Dimensions.PADDING_SIZE_LARGE,
              color: Theme.of(context).hintColor,
            ),
          ),
          bottom: _tabController == null ? null : TabBar(
            controller: _tabController,
            isScrollable: true,
            tabs: tabBarController.tablist,
              indicator: UnderlineTabIndicator(
                borderSide: BorderSide(
                  width: 3.0,
                  color: Theme.of(context).hintColor,
                ),
                insets: EdgeInsets.symmetric(horizontal:0.0)
            ),
            indicatorWeight: 0.0,
            labelColor: Theme.of(context).hintColor,
            labelStyle: TextStyle(
                fontSize:Dimensions. fontSizeLarge,
                fontWeight: poppinsBold.fontWeight
            ),
            labelPadding: EdgeInsets.only(
              left:Dimensions.PADDING_SIZE_EXTRA_LARGE,
              right:Dimensions.PADDING_SIZE_EXTRA_LARGE,
            ),
          ),
        ),
        drawer: drawer(context),
        body: _tabController == null ?
        Center(
            child: CircularProgressIndicator())
            : TabBarView(
          controller: _tabController,
          children: tabBarController.screenlist,
        ),
      );
    });
  }
}


