// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:gijuu/utills/dimensions.dart';
// import 'package:gijuu/utills/theme.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
//
//
// class Privacy extends StatefulWidget {
//
//   @override
//   _PrivacyState createState() => _PrivacyState();
// }
//
// class _PrivacyState extends State<Privacy> {
//   GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();
//
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         key: _scaffoldKey,
//         appBar: AppBar(
//           elevation: 2,
//           iconTheme:Theme.of(context).iconTheme ,
//           backgroundColor: Theme.of(context).backgroundColor,
//           title: Text("Privacy Policy",
//             style: TextStyle(
//                 fontSize: Dimensions.PADDING_SIZE_LARGE,
//                 color: AppTheme.blackfont),
//           ),
//         ),
//         body:WebView(
//           initialUrl: 'https://www.mygov.in/campaigns/millets/#:~:text=In%20addition%20to%20a%20plethora,2023%20the%20International%20Year%20Millets.',
//         ),
//         // Container(
//         //   margin: EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE,),
//         //   child: Text(" HTML WebView Put here.... "),
//         // )
//     );
//   }
// }


import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/utills/theme.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Privacy extends StatefulWidget {
  @override
  _PrivacyState createState() => _PrivacyState();
}

class _PrivacyState extends State<Privacy> {
  final Completer<WebViewController> _controller =
  Completer<WebViewController>();
  late WebViewController _con;

  String setHTML() {
    return ('<html><body>hello world</body></html>');
  }

  _loadHTML() async {
    _con.loadUrl(Uri.dataFromString(
        setHTML(),
        mimeType: 'text/html',
        encoding: Encoding.getByName('utf-8')
    ).toString());
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        iconTheme:Theme.of(context).iconTheme ,
        backgroundColor: Theme.of(context).backgroundColor,
        title: Text('Privacy Policies',
          style: TextStyle(
              fontSize: Dimensions.PADDING_SIZE_LARGE,
              color: Theme.of(context).hintColor,

          ),
        ),
      ),
      body: Builder(builder: (BuildContext context) {
        return WebView(
          javascriptMode: JavascriptMode.unrestricted,
          onWebViewCreated: (WebViewController webViewController) {
            _con = webViewController;
            _loadHTML();
          },
          onProgress: (int progress) {
            print("WebView is loading (progress : $progress%)");
          },
          gestureNavigationEnabled: true,
        );
      }),
    );
  }
}