
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_colors.dart';
import '../controllers/home_controller.dart';

class HomeSearchBar extends StatelessWidget {
  final HomeController controller;

  const HomeSearchBar({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),

          const Icon(
            Icons.search_rounded,
            color: AppColors.textMuted,
            size: 23,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: TextField(
              controller: controller.searchTextController,
              onChanged: controller.updateSearch,
              decoration: const InputDecoration(
                hintText: 'Search clothes, shoes, accessories...',
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),

          // Show clear icon only when search is not empty
          Obx(
            () => controller.searchQuery.value.isNotEmpty
                ? IconButton(
                    onPressed: controller.clearSearch,
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppColors.textMuted,
                    ),
                  )
                : const Padding(
                    padding: EdgeInsets.only(right: 14),
                    child: Icon(
                      Icons.tune_rounded,
                      color: AppColors.gold,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
