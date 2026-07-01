import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/products.dart';
import 'widgets/category_item.dart';
import 'widgets/flower_card.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/section_title.dart';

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
            fontSize: 24,
            letterSpacing: 4,
          ),
        ),
        actions: [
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
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "What flowers are you looking for today?",
                style: TextStyle(color: AppColors.grey, fontSize: 16),
              ),

              const SizedBox(height: 30),

              const SearchBarWidget(),

              const SizedBox(height: 35),

              const SectionTitle(title: "Categories"),

              const SizedBox(height: 20),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryItem(emoji: "🌹", title: "Roses"),
                  CategoryItem(emoji: "💐", title: "Bouquets"),
                  CategoryItem(emoji: "🌷", title: "Tulips"),
                  CategoryItem(emoji: "🌸", title: "Orchids"),
                ],
              ),

              const SizedBox(height: 40),

              const SectionTitle(title: "Featured Collection"),

              const SizedBox(height: 20),

              SizedBox(
                height: 360,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  itemCount: products.length,

                  itemBuilder: (context, index) {
                    final product = products[index];

                    return FlowerCard(
                      name: product.name,
                      image: product.image,
                      price: product.price,
                      rating: product.rating,
                      reviews: product.reviews,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
