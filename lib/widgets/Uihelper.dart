import 'dart:ui';

import 'package:flutter/material.dart';

class Uihelper {
  static CustomImage({required String img}) {
    return Image.asset("assets/images/$img");
  }

  static CustomText(
      {required String text,
        required Color Color,
        required FontWeight fontweight,
        String? fontfamly,
        required double fontsize}) {
    return Text(
      text,
      style: TextStyle(
          fontSize: fontsize,
          fontFamily: fontfamly ?? "regular",
          fontWeight: fontweight,
          color: Color),
    );
  }}