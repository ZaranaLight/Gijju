import 'package:carousel_slider/carousel_slider.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:gijuu/helper/route_helper.dart';
import 'package:gijuu/utills/config.dart';
import 'package:gijuu/utills/dimensions.dart';

class PostlikeView extends StatefulWidget {
  // final int? category;
  final int? app;


  PostlikeView({
    // this.category,
    this.app =1
  });

  @override
  _PostlikeViewState createState() => _PostlikeViewState();
}
class _PostlikeViewState extends State<PostlikeView> {
  @override
  int _currentIndex = Get.arguments['index'];


  // void _getlike(int postid, // ComanController comanController
  //     ) async{
  //
  //   //Device ID
  //   DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  //   AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
  //   // print('Running on ${androidInfo.id}');
  //
  //   print("**** API 4 ****");
  //   print(postid);
  //   Get.find<ComanController>().getlikepost(androidInfo.id,postid,widget.category!,widget.app!,);
  //   // comanController.getlikepost(widget.category!,postid,widget.app!,androidInfo.id);
  // }

  Widget build(BuildContext context) {
    return GetBuilder<ComanController> (builder: (comanController) {
      return Scaffold(
        appBar: AppBar(
          elevation: 2,
          iconTheme: Theme.of(context).iconTheme,
          backgroundColor: Theme.of(context).backgroundColor,
          title: Text("Post",
            style: TextStyle(
              fontSize: Dimensions.PADDING_SIZE_LARGE,
              color: Theme.of(context).hintColor,
            ),
          ),
        ),
        body: Column (
          children: [
            Container(
              margin: EdgeInsets.only(top: Dimensions.RADIUS_LARGE
              ),
              child: CarouselSlider.builder(
                itemCount: comanController.getpostlike != null ? comanController.getpostlike.length : 0,
                itemBuilder: (BuildContext context, int index, int pageViewIndex) =>
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                          Dimensions.PADDING_SIZE_OVER_LARGE
                      ),
                      child: Image.network(
                        AppConstants.IMAGE_BASE_URL + comanController.getpostlike[index]["image"],
                        fit: BoxFit.cover,
                      ),
                    ),
                options: CarouselOptions(
                    initialPage: Get.arguments['index'],
                    autoPlay: false,
                    enlargeCenterPage: true,
                    viewportFraction: 0.75,
                    aspectRatio: 1.2,
                    onPageChanged: (index,reason){
                      _currentIndex = index;
                      setState(() {
                        print(comanController.getpostlike[index]["id"],);
                        print(_currentIndex);
                      });
                    }
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 10,
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //   children: [
            //     Container(
            //       decoration: BoxDecoration(
            //         color: Theme.of(context).disabledColor,
            //         borderRadius: BorderRadius.circular(Dimensions.PADDING_LARGE
            //         ),
            //       ),
            //       height: MediaQuery.of(context).size.height / 11,
            //       width: MediaQuery.of(context).size.height / 11,
            //       child: InkWell(
            //         onTap: () {
            //           // _getlike(comanController.postcategory[widget.category!.toString()][_currentIndex]["id"],);
            //           // print(comanController.postcategory[widget.category!.toString()]);
            //         },
            //         child: Icon(
            //           Icons.thumb_up_alt_outlined,
            //           size: Dimensions.Icon_Large_Size,
            //           color: Colors.black,
            //         ),
            //       ),
            //     ),
            //     Container(
            //       height: MediaQuery.of(context).size.height / 11,
            //       width: MediaQuery.of(context).size.height / 11,
            //       decoration: BoxDecoration(color: Theme.of(context).disabledColor,
            //         borderRadius: BorderRadius.circular(Dimensions.PADDING_LARGE
            //         ),
            //       ),
            //       child: InkWell(
            //         onTap: () => Get.toNamed(RouteHelper.share),
            //         child: Icon(
            //           Icons.share,
            //           size: Dimensions.Icon_Large_Size,
            //           color: Colors.purpleAccent,
            //         ),
            //       ),
            //     ),
            //   ],
            // )
          ],
        ),
      );
    });
  }
}
