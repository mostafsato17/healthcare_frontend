import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';

/// Show a styled toast across the app using `toastification`.
///
/// Example:
/// ```dart
/// showAppToast(
///   title: "Added to cart",
///   message: "Product successfully added.",
///   type: ToastificationType.success,
/// );
/// ```
void showAppToast({
  required String title,
  String? message,
  ToastificationType type = ToastificationType.info,
  Duration autoCloseDuration = const Duration(seconds: 3),
  Alignment alignment = Alignment.bottomCenter,
}) {
  final BuildContext? context = Get.context;
  if (context == null) return;

  // Icon + colors per toast type
  IconData icon;
  Color background;
  Color foreground;

  switch (type) {
    case ToastificationType.success:
      icon = Icons.check_circle;
      background = Colors.green.shade600;
      foreground = Colors.white;
      break;
    case ToastificationType.error:
      icon = Icons.error;
      background = Colors.red.shade600;
      foreground = Colors.white;
      break;
    case ToastificationType.warning:
      icon = Icons.warning;
      background = Colors.amber.shade700;
      foreground = Colors.black87;
      break;
    case ToastificationType.info:
    default:
      icon = Icons.info;
      background = Colors.blue.shade600;
      foreground = Colors.white;
      break;
  }

  toastification.show(
    context: context,
    type: type,
    autoCloseDuration: autoCloseDuration,
    style: ToastificationStyle.fillColored,
    alignment: alignment,
    showProgressBar: true,
    primaryColor: background,
    backgroundColor: background,
    foregroundColor: foreground,
    icon: Icon(icon, color: foreground),
    title: Text(
      title,
      style: TextStyle(color: foreground, fontWeight: FontWeight.w600),
    ),
    description:
        message != null && message.isNotEmpty
            ? Text(
              message,
              style: TextStyle(color: foreground.withOpacity(0.9)),
            )
            : null,
  );
}
