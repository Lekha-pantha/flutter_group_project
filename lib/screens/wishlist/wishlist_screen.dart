
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../models/product_model.dart';
import '../home/product_details_screen.dart';
import 'wishlist_controller.dart';

class WishlistScreen extends StatelessWidget {
  WishlistScreen({super.key});

  final WishlistController controller =
      Get.isRegistered<WishlistController>()
          ? Get.find<WishlistController>()
          : Get.put(
              WishlistController(),
              permanent: true,
            );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,

      appBar: AppBar(
        title: const Text(
          'My Wishlist',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,
        actions: [
          Obx(
            () => Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 18),
                child: Text(
                  '${controller.wishlistCount} Items',
                  style: const TextStyle(
                    color: AppColors.gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      body: Obx(() {
        if (controller.wishlist.isEmpty) {
          return _emptyWishlist();
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.wishlist.length,
          separatorBuilder: (_, _) =>
              const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final product = controller.wishlist[index];

            return _wishlistItem(product);
          },
        );
      }),
    );
  }

  Widget _emptyWishlist() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 90,
              color: AppColors.gold.withValues(alpha: 0.6),
            ),

            const SizedBox(height: 20),

            const Text(
              'Your Wishlist is Empty!',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Save your favourite fashion items here '
              'and shop them whenever you want.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textMuted,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('Explore Products'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _wishlistItem(Product product) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          // Product image
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(
              product.image,
              width: 105,
              height: 125,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) {
                return Container(
                  width: 105,
                  height: 125,
                  color: AppColors.surface,
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.textMuted,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 14),

          // Product information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.category.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.gold,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.ink,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Rs. ${product.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 36,
                        child: ElevatedButton(
                          onPressed: () {
                            Get.to(
                              () => ProductDetailsScreen(
                                product: product,
                              ),
                              preventDuplicates: false,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.ink,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(9),
                            ),
                          ),
                          child: const Text(
                            'View Product',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                    ),

                    IconButton(
                      tooltip: 'Remove from wishlist',
                      onPressed: () {
                        controller.removeFromWishlist(product);

                        Get.snackbar(
                          'Removed',
                          '${product.name} removed from wishlist.',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: Colors.redAccent,
                        size: 25,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
