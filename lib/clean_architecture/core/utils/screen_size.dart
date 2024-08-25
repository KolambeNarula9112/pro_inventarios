import 'package:flutter/material.dart';

enum ScreenSize {
  small(300),
  normal(400),
  large(600),
  extraLarge(1000);

  final double size;
  const ScreenSize(this.size);
}

// get screen size
double getSize(BuildContext context, double small, double large, double size) {
  double shorterSideSize = MediaQuery.sizeOf(context)
      .shortestSide; // Gives us the shortest side of the device
  return shorterSideSize < ScreenSize.large.size ? small * size : large * size;
}
// if (deviceWidth > ScreenSize.extraLarge.size) return ScreenSize.extraLarge;
// if (deviceWidth > ScreenSize.large.size) return ScreenSize.large;
// if (deviceWidth > ScreenSize.normal.size) return ScreenSize.normal;
// return ScreenSize.small;
