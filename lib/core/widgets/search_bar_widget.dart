import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,

      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppRadius.medium,
      ),

      child: const TextField(
        style: TextStyle(color: AppColors.white, fontSize: 16),

        decoration: InputDecoration(
          hintText: "Search flowers...",
          hintStyle: TextStyle(color: AppColors.grey),

          prefixIcon: Icon(Icons.search, color: AppColors.grey),

          border: InputBorder.none,

          contentPadding: EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}
