
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/product_model.dart';

class WishlistController extends GetxController {
  final RxList<Product> wishlist = <Product>[].obs;

  // Check if product exists in wishlist
  bool isSaved(Product product) {
    return wishlist.any((item) => item.id == product.id);
  }

  // Add or remove product
  void toggleWishlist(Product product) {
    if (isSaved(product)) {
      removeFromWishlist(product);

      Get.snackbar(
        'Removed from Wishlist',
        '${product.name} has been removed.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.black87,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
    } else {
      wishlist.add(product);

      Get.snackbar(
        'Added to Wishlist ❤️',
        '${product.name} has been saved.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.black87,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
    }
  }

  // Remove individual product
  void removeFromWishlist(Product product) {
    wishlist.removeWhere(
      (item) => item.id == product.id,
    );
  }

  // Clear wishlist
  void clearWishlist() {
    wishlist.clear();
  }

  // Wishlist count
  int get wishlistCount => wishlist.length;
}
