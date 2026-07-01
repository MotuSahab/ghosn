import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  static List<BoxShadow> luxury = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.30),
      blurRadius: 25,
      spreadRadius: 2,
      offset: const Offset(0, 12),
    ),
  ];
}
