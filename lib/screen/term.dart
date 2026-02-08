import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:gijuu/utills/dimensions.dart';
import 'package:gijuu/utills/theme.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TermAndCondition extends StatefulWidget {
  @override
  _TermAndConditionState createState() => _TermAndConditionState();
}

class _TermAndConditionState extends State<TermAndCondition> {
  final Completer<WebViewController> _controller =
  Completer<WebViewController>();
  late WebViewController _con;

  String setHTML() {
    return ('<html><body>Term And Condition </body></html>');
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
        title: Text('Terms of Service',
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