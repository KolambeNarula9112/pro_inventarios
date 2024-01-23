import 'package:flutter/material.dart';

class QuarterCircleClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) {
    return Rect.fromCircle(
     center: const Offset(0, 0),
      radius: size.width,
      
    );
  }

  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) {
    return false;
  }
}