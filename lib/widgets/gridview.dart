import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:gijuu/helper/route_helper.dart';
import 'package:gijuu/utills/config.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/widgets/custom_snackbar.dart';



class GridViews extends StatefulWidget {
  final String image;
  final Function onTap;
  int? category;
  final int? limit;
  final ComanController? comanController;
  GridViews({required this.image, required this.onTap, this.category, this.limit,this.comanController
  });

  @override
  State<GridViews> createState() => _GridViewsState();
}

class _GridViewsState extends State<GridViews> {
  GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();
  ScrollController? _scrollController;
   // List dataList = [];
  var offset = 0;
  bool isLoading = false;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {

      print("**** API 3 ****");
      // widget.comanController!.getPostCategory(widget.category!, widget.limit!, offset);
      abc();
    });
  }

 Future <void> abc()async {
   await Get.find<ComanController>().getPostCategory(widget.category!,widget.limit!, offset);
    _scrollController = new ScrollController()
      ..addListener(_scrollListener);
  }

  _scrollListener() async{
    if (_scrollController!.position.pixels >= _scrollController!.position.maxScrollExtent ) {
      setState(() {
        isLoading = true;
      });
      await(offset = offset + 10);
      // print(offset);
      // print(widget.comanController?.postcategory[widget.category.toString()].length);
      await abc();
      setState(()  {
        isLoading=false;
        // offset<= widget.comanController?.postcategory[widget.category.toString()].length
        widget.comanController?.postcategory[widget.category.toString()].length>offset
            ?
        Container()
            :
        showCustomSnackBar("NO More Image",context);
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController?.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return GetBuilder<ComanController> (builder: (comanController)
    {
      return Scaffold(
          backgroundColor: Theme.of(context).backgroundColor,
          key: _scaffoldKey,
          body:RefreshIndicator(
              backgroundColor: Theme.of(context).backgroundColor,
              color:Theme.of(context).errorColor,
              onRefresh: () {
                offset=0;
                Get.find<ComanController>().getPostCategory(widget.category!,widget.limit!, offset);
                return Future.delayed(
                    Duration(seconds: 1));
              },
              child:comanController.postcategory[widget.category.toString()]==null
                  ?
              Center(
                  child: CircularProgressIndicator()
              )
                  : comanController.postcategory[widget.category.toString()].length!=0
                  ?
              SizedBox(
                child: Padding(
                    padding: EdgeInsets.only(
                        left: Dimensions.RADIUS_DEFAULT,
                        right: Dimensions.RADIUS_DEFAULT
                    ),
                    child: Stack(
                      children: [
                        Container(
                            height: MediaQuery.of(context).size.height-140,
                            // height:  isLoading!=true ? MediaQuery.of(context).size.height-140:600,
                            child: GridView.builder(
                              controller: _scrollController,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 05,
                                crossAxisSpacing: 10,
                              ),
                              itemCount: comanController.postcategory[widget.category.toString()]!= null ? comanController.postcategory[widget.category.toString()].length:0,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  onTap: () => {
                                    setState(() {
                                      Get.toNamed(RouteHelper.getArrayRought(widget.category!),
                                          arguments:
                                          {
                                            "index":index
                                          });
                                      // print(index),
                                      // print(comanController.postcategory[widget.category!.toString()][index]["id"]);
                                    }),
                                    // widget.onTap(),
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(
                                        top: Dimensions.PADDING_SIZE_EXTRA_SMALL
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(Dimensions.PADDING_SIZE_SMALL),
                                      ),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                          Dimensions.RADIUS_SMALL
                                      ),
                                      child: FadeInImage.assetNetwork(
                                        placeholder: 'asset/image/download.png',
                                        image: AppConstants.IMAGE_BASE_URL+comanController.postcategory[widget.category.toString()][index]["image"],
                                        fit: BoxFit.cover,
                                      ),
                                      // child: Image.network(
                                      //   AppConstants.IMAGE_BASE_URL+comanController.postcategory[widget.category.toString()][index]["image"],
                                      //   fit: BoxFit.cover,
                                      // ),
                                    ),
                                  ),
                                );},
                            )
                        ),
                        isLoading==true
                            ?
                        Container(
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(top: 600),
                          child:  CircularProgressIndicator(),
                        ):
                        Container(),
                      ],
                    )
                ),
              )
                  :
              Center(
                  child: Text("Data Not Found",
                    style: TextStyle(fontSize: 25),
                  )
              )
          )
      );
    });
  }
}
