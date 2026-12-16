
import 'package:basket/screens/cart/controllers/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_colors.dart';
// import '../../cart/controllers/cart_screen.dart';
import '../../cart/controllers/cart_controller.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    // Get existing CartController or create one
    final CartController cartController =
        Get.isRegistered<CartController>()
            ? Get.find<CartController>()
            : Get.put(
                CartController(),
                permanent: true,
              );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Brand name
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'POSHAK',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'WEAR YOUR STYLE',
              style: TextStyle(
                fontSize: 10,
                letterSpacing: 2,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),

        // Action icons
        Row(
          children: [
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Notifications coming soon!'),
                  ),
                );
              },
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.ink,
                size: 26,
              ),
            ),

            // Shopping bag with live cart badge
            Obx(() {
              final count = cartController.totalItems;

              return IconButton(
                onPressed: () {
                  Get.to(() => CartScreen());
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(
                      Icons.shopping_bag_outlined,
                      color: AppColors.ink,
                      size: 26,
                    ),

                    if (count > 0)
                      Positioned(
                        right: -8,
                        top: -7,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          constraints: const BoxConstraints(
                            minWidth: 17,
                            minHeight: 17,
                          ),
                          decoration: const BoxDecoration(
                            color: AppColors.gold,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            count > 99 ? '99+' : '$count',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ],
        ),
      ],
    );
  }
}
