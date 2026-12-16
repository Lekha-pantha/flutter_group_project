
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../controllers/bottom_nav_controller.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {

    final BottomNavController controller =
        Get.find<BottomNavController>();

    final List<IconData> icons = [
      Icons.home_outlined,
      Icons.shopping_bag_outlined,
      Icons.favorite_border,
      Icons.shopping_cart_outlined,
      Icons.person_outline,
    ];

    final List<String> labels = [
      'Home',
      'Shop',
      'Wishlist',
      'Cart',
      'Profile',
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Obx(
          () => Row(
            children: List.generate(
              icons.length,
              (index) {
                final bool isSelected =
                    controller.selectedIndex.value == index;

                return Expanded(
                  child: InkWell(
                    onTap: () {
                      controller.changeTab(index);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            icons[index],
                            size: 24,
                            color: isSelected
                                ? AppColors.gold
                                : Colors.grey,
                          ),

                          const SizedBox(height: 4),

                          Text(
                            labels[index],
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isSelected
                                  ? AppColors.gold
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
