import 'package:flutter/material.dart';
import 'package:get/utils.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/utills/styles.dart';

class DrawerTitleWidget extends StatelessWidget {
  final IconData icon;
  final String value;
  // final String title;
  final bool? bold;
  final Color? color;
  final Function onTap;
  final double? size;
  DrawerTitleWidget(
      {
        required this.icon,
        required this.value,
        // required this.title,
        this.bold,
        this.color,
        this.size,
        required this.onTap}
      );

  @override
  Widget build(BuildContext context) {
    return
      InkWell(
          onTap: ()=>{
            onTap()
          },
          child: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 20),
                  child: Icon(
                    icon,
                    color: color,
                    size: size,
                  ),
                  // Image.asset(
                  //   title,
                  //   width: 25,
                  // ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(15, 5, 0, 5),
                  child: Text(
                    value,
                    style: poppinsRegular.copyWith(
                        fontSize: Dimensions.fontSizeLarge,
                        color: Theme.of(context).hintColor,
                        fontWeight: poppinsBold.fontWeight
                    ),
                  ),
                ),
              ]
          )
      );
  }
}
