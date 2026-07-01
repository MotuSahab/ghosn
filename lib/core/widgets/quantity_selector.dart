import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class QuantitySelector extends StatefulWidget {
  const QuantitySelector({super.key});

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  int quantity = 1;

  void increase() {
    setState(() {
      quantity++;
    });
  }

  void decrease() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: decrease,
          icon: const Icon(Icons.remove_circle_outline, color: AppColors.gold),
        ),

        Text(
          quantity.toString(),
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        IconButton(
          onPressed: increase,
          icon: const Icon(Icons.add_circle_outline, color: AppColors.gold),
        ),
      ],
    );
  }
}
