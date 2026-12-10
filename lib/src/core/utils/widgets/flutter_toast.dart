import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FlutterToast {
  Color backgroundColor;
  Color textColor;
  String msg;
  double fontSize;

  FlutterToast({
    required this.backgroundColor,
    required this.msg,
    required this.textColor,
    required this.fontSize,
  });

  Future<bool?> flutterToastWidgets() async {
    return Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: fontSize,
    );
  }
}
