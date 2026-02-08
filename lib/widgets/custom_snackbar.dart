import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gijuu/utills/dimensions.dart';

showCustomSnackBar(String message, BuildContext context,{bool isError = true}) {
  if(message != null && message.isNotEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      dismissDirection: DismissDirection.horizontal,
      margin: EdgeInsets.all(
          Dimensions.RADIUS_DEFAULT
      ),
      duration: Duration(seconds: 3),
      backgroundColor: isError ? Colors.red : Colors.green,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
              Dimensions.RADIUS_SMALL
          )
      ),
      content: Text(
          message,
          style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize:16,
              color: Colors.white
          )
      ),
    ));
  }
}