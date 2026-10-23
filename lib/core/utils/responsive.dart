import 'package:flutter/material.dart';

abstract class Responsive {
  static double width(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static double height(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  static double pixelRatio(BuildContext context) =>
      MediaQuery.devicePixelRatioOf(context);
}
