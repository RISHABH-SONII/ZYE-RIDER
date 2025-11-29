import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AppToast {
  AppToast._();

  /// 🔸 Generic toast
  static void show({
    required BuildContext context,
    required String message,
    Color? color,
    IconData? icon,
    bool isTop = false,
    bool autoDismiss = true,
    Duration duration = const Duration(seconds: 2),
  }) {
    CherryToast(
      icon: icon ?? Icons.notifications_none_rounded,
      themeColor: color ?? const Color(0xFF007AFF),
      backgroundColor: Colors.white,
      shadowColor: Colors.black.withOpacity(0.1),
      borderRadius: 6,
      toastPosition: isTop ? Position.top : Position.bottom,
      description: Text(
        message,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
      ),
      animationType: AnimationType.fromBottom,
      animationDuration: const Duration(milliseconds: 500),
      autoDismiss: autoDismiss,
      toastDuration: duration,
      displayCloseButton: false,
      disableToastAnimation: false,
      enableIconAnimation: false,
      displayIcon: true,
    ).show(context);
  }

  /// 🔴 Error toast
  static void error(BuildContext context, String message) {
    CherryToast.error(
      description: Text(
        message,
        style: const TextStyle(color: Colors.black, fontSize: 13.5),
      ),
      toastPosition: Position.top,
      borderRadius: 12,
      backgroundColor: Colors.white,
      animationType: AnimationType.fromLeft,
      animationDuration: const Duration(milliseconds: 400),
      autoDismiss: true,
      toastDuration: const Duration(seconds: 2),
      displayCloseButton: false,
    ).show(context);
  }

  /// 🟢 Success toast
  static void success(BuildContext context, String message) {
    CherryToast.success(
      description: Text(
        message,
        style: const TextStyle(color: Colors.black, fontSize: 13.5),
      ),
      toastPosition: Position.top,
      borderRadius: 12,
      backgroundColor: Colors.white,
      animationType: AnimationType.fromLeft,
      animationDuration: const Duration(milliseconds: 400),
      autoDismiss: true,
      toastDuration: const Duration(seconds: 2),
      displayCloseButton: false,
    ).show(context);
  }

  /// 🟡 Warning toast
  static void warning(BuildContext context, String message) {
    CherryToast.warning(
      description: Text(
        message,
        style: const TextStyle(color: Colors.black, fontSize: 13.5),
      ),
      toastPosition: Position.bottom,
      borderRadius: 6,
      backgroundColor: Colors.white,
      animationType: AnimationType.fromBottom,
      animationDuration: const Duration(milliseconds: 400),
      autoDismiss: true,
      toastDuration: const Duration(seconds: 2),
      displayCloseButton: false,
    ).show(context);
  }

  /// 🔵 Info toast
  static void info(BuildContext context, String message) {
    CherryToast.info(
      description: Text(
        message,
        style: const TextStyle(color: Colors.black, fontSize: 13.5),
      ),
      toastPosition: Position.bottom,
      borderRadius: 6,
      height: 25,
      backgroundColor: Colors.white,
      animationType: AnimationType.fromBottom,
      animationDuration: const Duration(milliseconds: 400),
      autoDismiss: true,
      toastDuration: const Duration(seconds: 2),
      displayCloseButton: false,
    ).show(context);
  }

  static toastMessage(String message) {
    Fluttertoast.showToast(
      webPosition: "center",
      timeInSecForIosWeb: 3,
      webBgColor: "linear-gradient(to right, #FFC100, #FC4A00)",
      toastLength: Toast.LENGTH_SHORT,
      msg: message,
      webShowClose: true,
      backgroundColor: const Color(0xff191818).withOpacity(0.5),
      textColor: Colors.white,
    );
  }
}

/*class AppToast {
  AppToast._();
  static toastMessage(String message) {
    Fluttertoast.showToast(
      webPosition: "center",
      timeInSecForIosWeb: 3,
      webBgColor: "linear-gradient(to right, #FFC100, #FC4A00)",
      toastLength: Toast.LENGTH_SHORT,
      msg: message,
      webShowClose: true,
      backgroundColor: const Color(0xff191818).withOpacity(0.5),
      textColor: Colors.white,
    );
  }
}*/
