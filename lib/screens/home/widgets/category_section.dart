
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
    Icons.devices_rounded,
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
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppColors.ink,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Obx(() {
          final selectedIndex =
              controller.selectedCategoryIndex.value;

          return SizedBox(
            height: 105,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: controller.categories.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(width: 18),

              itemBuilder: (context, index) {
                final isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    controller.selectCategory(index);
                  },

                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration:
                            const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        height: 62,
                        width: 62,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.ink
                              : AppColors.surface,
                          borderRadius:
                              BorderRadius.circular(19),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.gold
                                : AppColors.border,
                            width: isSelected ? 2 : 1,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: AppColors.gold
                                        .withValues(alpha: 0.18),
                                    blurRadius: 10,
                                    offset: const Offset(0, 3),
                                  ),
                                ]
                              : [],
                        ),

                        child: Icon(
                          categoryIcons[index],
                          color: isSelected
                              ? AppColors.gold
                              : AppColors.textMuted,
                          size: 27,
                        ),
                      ),

                      const SizedBox(height: 8),

                      AnimatedDefaultTextStyle(
                        duration:
                            const Duration(milliseconds: 200),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isSelected
                              ? AppColors.ink
                              : AppColors.textMuted,
                        ),
                        child: Text(
                          controller.categories[index],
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
