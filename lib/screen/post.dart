import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:gijuu/utills/config.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:http/http.dart';

class arrayWidget extends StatefulWidget {
  final int? category;
  arrayWidget({
    this.category});

  @override
  _arrayWidgetState createState() => _arrayWidgetState();
}
class _arrayWidgetState extends State<arrayWidget> {
  @override
  int _currentIndex = Get.arguments['index'];
  bool isPressed =  true;
  // CarouselController carouselController = CarouselController();

@override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void _getlike(int postid, ComanController comanController ) async {
    //Device ID
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    print("**** API 4 ****");
    print(postid);

    var found =  comanController.likearray.contains(postid);
    if(found==false){
      // comanController.likearray.add(postid);
      var abc = comanController.likearray;
      abc.add(postid);
      print(abc);
    }
    else{
      // comanController.likearray.remove(postid);
      var abc = comanController.likearray;
      abc.remove(postid);
      print(abc);
    }
    Get.find<ComanController>().getlikepost(androidInfo.id,postid,widget.category!,app,);
    // comanController.getlikepost(widget.category!,postid,widget.app!,androidInfo.id);
}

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
                  // carouselController: carouselController,
                  itemCount: comanController.postcategory[widget.category.toString()] != null ? comanController.postcategory[widget.category.toString()].length : 0,
                  itemBuilder: (BuildContext context, int index, int pageViewIndex) =>
                      GetBuilder<ComanController>(
                        builder: (context) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(
                                Dimensions.PADDING_SIZE_OVER_LARGE
                            ),
                            child:Image.network(
                              AppConstants.IMAGE_BASE_URL + comanController.postcategory[widget.category!.toString()][index]["image"],
                              // image,
                              fit: BoxFit.cover,
                            ),
                          );
                        }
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
                        print(_currentIndex);
                      });
                    }
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height / 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).disabledColor,
                      borderRadius: BorderRadius.circular(Dimensions.PADDING_LARGE
                      ),
                    ),
                    height: MediaQuery.of(context).size.height / 11,
                    width: MediaQuery.of(context).size.height / 11,
                    child: InkWell(
                      onTap: () {
                         _getlike(comanController.postcategory[widget.category!.toString()][_currentIndex]["id"],comanController);
                        },
                      child: Icon(
                        Icons.thumb_up_alt_outlined,
                        size: Dimensions.Icon_Large_Size,
                        color:(comanController.likearray.contains(
                            comanController.postcategory[widget.category!.toString()][_currentIndex]["id"]) ?
                        Theme.of(context).errorColor :
                        Theme.of(context).hintColor
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: MediaQuery.of(context).size.height / 11,
                    width: MediaQuery.of(context).size.height / 11,
                    decoration: BoxDecoration(color: Theme.of(context).disabledColor,
                      borderRadius: BorderRadius.circular(Dimensions.PADDING_LARGE
                      ),
                    ),
                    child: InkWell(
                      onTap: () async {
                        Uri uri = Uri.parse(AppConstants.IMAGE_BASE_URL + comanController.postcategory[widget.category!.toString()][_currentIndex]["image"]);
                        var response =  await get(uri);
                        var documentDirectory = await getApplicationDocumentsDirectory();
                        var firstPath = documentDirectory.path;
                        var filePathAndName = documentDirectory.path + '/images\pic.jpg';
                        await Directory(firstPath).create(recursive: true);
                        File file2 = new File(filePathAndName);
                        file2.writeAsBytesSync(response.bodyBytes);
                       Share.shareFiles([file2.path]);
                      },
                      child: Icon(
                        Icons.share,
                        size: Dimensions.Icon_Large_Size,
                        color: Colors.purpleAccent,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
    });
  }
}
