import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final int reviews;

  const RatingStars({super.key, required this.rating, required this.reviews});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star, color: AppColors.gold, size: 20),

        const SizedBox(width: 6),

        Text(
          rating.toString(),
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(width: 8),

        Text(
          "($reviews reviews)",
          style: const TextStyle(color: AppColors.grey, fontSize: 14),
        ),
      ],
    );
  }
}
