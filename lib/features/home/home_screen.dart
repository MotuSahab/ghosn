import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/category_item.dart';
import '../../core/widgets/flower_card.dart';
import '../../core/widgets/hero_banner.dart';
import '../../core/widgets/search_bar_widget.dart';
import '../../core/widgets/section_header.dart';
import '../../data/products.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          "GHOSN",
          style: TextStyle(
            color: AppColors.gold,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
            fontSize: 26,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: AppColors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: AppColors.white,
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Good Evening 👋",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Find the perfect bouquet for every occasion.",
                style: TextStyle(color: AppColors.grey, fontSize: 16),
              ),

              const SizedBox(height: 28),

              const SearchBarWidget(),

              const SizedBox(height: 28),

              const HeroBanner(),

              const SizedBox(height: 35),

              const SectionHeader(title: "Categories"),

              const SizedBox(height: 18),

              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CategoryItem(icon: Icons.local_florist, label: "Roses"),

                    SizedBox(width: 16),

                    CategoryItem(icon: Icons.eco, label: "Tulips"),

                    SizedBox(width: 16),

                    CategoryItem(icon: Icons.filter_vintage, label: "Lilies"),

                    SizedBox(width: 16),

                    CategoryItem(icon: Icons.spa, label: "Orchids"),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              const SectionHeader(title: "Best Sellers"),

              const SizedBox(height: 18),

              SizedBox(
                height: 360,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];

                    return FlowerCard(
                      name: product.name,
                      price: "SAR ${product.price}",
                      image: product.image,
                      rating: product.rating,
                      reviews: product.reviews,
                    );
                  },
                ),
              ),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}
