import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/controller/coman_controller.dart';
import 'package:gijuu/controller/tabber_controller.dart';
import 'package:gijuu/helper/route_helper.dart';
import 'package:gijuu/utills/config.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/utills/response_model.dart';


class GridViewLIke extends StatefulWidget {
  final String image;
  final Function onTap;
  final int? category;
  final int? limit;
  // final int? offset;
  // final ComanController? comanController;
  GridViewLIke({
    required this.image,
    required this.onTap,
    this.category,
     this.limit,
    // this.offset,
    // this.comanController
  });

  @override
  State<GridViewLIke> createState() => _GridViewLIkeState();
}

class _GridViewLIkeState extends State<GridViewLIke> {
  GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();
  var offset = 0;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // print("**** API 3 ****");
       // Get.find<ComanController>().getPostCategory(widget.category!, widget.limit!, offset);
    });
  }
  @override
  Widget build(BuildContext context) {
      return GetBuilder<ComanController> (builder: (comanController)
      {
        return Scaffold(
          backgroundColor: Theme.of(context).backgroundColor,
          key: _scaffoldKey,
          body: RefreshIndicator(
            onRefresh: () {
              return Future.delayed(
                Duration(seconds: 1),);
            },
            child: SizedBox(
              child: Padding(
                padding: EdgeInsets.only(
                    left: Dimensions.RADIUS_DEFAULT,
                    right: Dimensions.RADIUS_DEFAULT
                ),
                child: Container(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 05,
                      crossAxisSpacing: 10,
                    ),
                    itemCount: comanController.getpostlike!= null ? comanController.getpostlike.length:0,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () => {
                          print("===========Array ID=========="),
                          print(widget.category),
                          Get.toNamed(RouteHelper.getPostlikeViewRought(),
                              arguments:
                              {
                                "index":index
                              }
                          ),
                          // widget.onTap(),
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                              top: Dimensions.PADDING_SIZE_EXTRA_SMALL
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(
                              Radius.circular(Dimensions.PADDING_SIZE_SMALL
                              ),
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                                Dimensions.RADIUS_SMALL
                            ),
                            child: Image.network(
                              AppConstants.IMAGE_BASE_URL+comanController.getpostlike[index]["image"],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );},
                  ),
                ),
              ),
            ),
          ),
        );
      });
  }
}

