
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../../../core/app_colors.dart';

class CategorySection extends StatelessWidget {
  final HomeController controller;

  const CategorySection({
    super.key,
    required this.controller,
  });

  final List<IconData> categoryIcons = const [
    Icons.grid_view_rounded,
    Icons.man_rounded,
    Icons.woman_rounded,
    Icons.directions_walk_rounded,
    Icons.shopping_bag_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Categories',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.ink,
            ),
          ),
        ),
        const SizedBox(height: 16),

        Obx(() {
          // Read the observable inside this Obx builder.
          final selectedIndex =
              controller.selectedCategoryIndex.value;

          return SizedBox(
            height: 95,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: controller.categories.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () => controller.selectCategory(index),
                  child: Column(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.ink
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.gold
                                : AppColors.border,
                          ),
                        ),
                        child: Icon(
                          categoryIcons[index],
                          color: isSelected
                              ? AppColors.gold
                              : AppColors.textMuted,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        controller.categories[index],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isSelected
                              ? AppColors.ink
                              : AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        }),
      ],
    );
  }
}
