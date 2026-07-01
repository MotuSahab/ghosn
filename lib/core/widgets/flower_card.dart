import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class FlowerCard extends StatelessWidget {
  final String name;
  final String price;
  final String image;
  final double rating;
  final int reviews;

  const FlowerCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border, color: AppColors.gold),
              ),
            ),

            Expanded(
              child: Center(child: Image.asset(image, fit: BoxFit.contain)),
            ),

            const SizedBox(height: 12),

            Text(
              name,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),

                const SizedBox(width: 4),

                Text(
                  rating.toString(),
                  style: const TextStyle(color: AppColors.white),
                ),

                const SizedBox(width: 6),

                Text(
                  "($reviews)",
                  style: const TextStyle(color: AppColors.grey),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    color: AppColors.gold,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.add_shopping_cart,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}
