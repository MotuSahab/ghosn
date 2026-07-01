import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class PriceTag extends StatelessWidget {
  final double price;

  const PriceTag({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return Text(
      "SAR ${price.toStringAsFixed(0)}",
      style: const TextStyle(
        color: AppColors.gold,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
