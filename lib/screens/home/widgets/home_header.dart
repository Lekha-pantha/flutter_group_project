
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_colors.dart';
// import '../../cart/controllers/cart_screen.dart';
import '../../cart/controllers/cart_screen.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../wishlist/wishlist_controller.dart';
import '../../wishlist/wishlist_screen.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController cartController =
        Get.find<CartController>();

    final WishlistController wishlistController =
        Get.find<WishlistController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Brand logo
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.checkroom_rounded,
            color: AppColors.gold,
            size: 22,
          ),
        ),

        // Action icons
        Row(
          children: [
            // Notification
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

            // Wishlist with live badge
            Obx(() {
              final count = wishlistController.wishlistCount;

              return IconButton(
                onPressed: () {
                  Get.to(() =>  WishlistScreen());
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(
                      Icons.favorite_border_rounded,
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
                            color: Colors.redAccent,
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
