

import 'package:basket/screens/cart/controllers/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../models/product_model.dart';

import '../cart/controllers/cart_controller.dart';
// import '../cart/controllers/cart_screen.dart';


import '../wishlist/wishlist_controller.dart';
import '../wishlist/wishlist_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState
    extends State<ProductDetailsScreen> {

  int quantity = 1;
  String? selectedSize;

late CartController cartController;
late WishlistController wishlistController;

  List<String> get availableSizes {
    if (widget.product.category == 'Shoes') {
      return ['39', '40', '41', '42', '43'];
    }

    if (widget.product.category == 'Men' ||
        widget.product.category == 'Women') {
      return ['S', 'M', 'L', 'XL'];
    }

    return [];
  }

 @override
void initState() {
  super.initState();

  // Initialize Cart Controller
  if (!Get.isRegistered<CartController>()) {
    Get.put(CartController(), permanent: true);
  }

  cartController = Get.find<CartController>();

  // Initialize Wishlist Controller
  if (!Get.isRegistered<WishlistController>()) {
    Get.put(WishlistController(), permanent: true);
  }

  wishlistController = Get.find<WishlistController>();
}
  // Add product to cart
  void addProductToCart() {

    if (availableSizes.isNotEmpty &&
        selectedSize == null) {

      Get.snackbar(
        'Select a Size',
        'Please choose your product size first.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.ink,
        colorText: Colors.white,
      );

      return;
    }

    cartController.addToCart(
      product: widget.product,
      quantity: quantity,
      size: selectedSize,
    );

    Get.snackbar(
      'Added to Cart',
      '${widget.product.name} added successfully.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.ink,
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {

    final product = widget.product;

    return Scaffold(
      backgroundColor: AppColors.bg,

      appBar: AppBar(
        title: const Text(
          'Product Details',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),

        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,

        actions: [

          // Wishlist Heart
          Obx(() {
            final saved =
                wishlistController.isSaved(product);

            return IconButton(
              tooltip: 'Add to Wishlist',
              onPressed: () {
                wishlistController.toggleWishlist(product);
              },
              icon: Icon(
                saved
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: saved
                    ? Colors.redAccent
                    : AppColors.ink,
                size: 26,
              ),
            );
          }),

          // Open Wishlist
          IconButton(
            tooltip: 'My Wishlist',
            onPressed: () {
              Get.to(() => WishlistScreen());
            },
            icon: const Icon(
              Icons.bookmark_outline_rounded,
              color: AppColors.ink,
            ),
          ),

          // Open Cart
          IconButton(
            tooltip: 'My Cart',
            onPressed: () {
              Get.to(() => CartScreen());
            },
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: AppColors.ink,
            ),
          ),

          const SizedBox(width: 5),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Product Image
            Container(
              height: 380,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.network(
                  product.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) {
                    return const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 55,
                        color: AppColors.textMuted,
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Category
                  Text(
                    product.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),

                  const SizedBox(height: 9),

                  // Product Name
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Price
                  Row(
                    children: [

                      Text(
                        'Rs. ${product.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          color: AppColors.ink,
                        ),
                      ),

                      if (product.oldPrice != null) ...[
                        const SizedBox(width: 12),

                        Text(
                          'Rs. ${product.oldPrice!.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.textMuted,
                            decoration:
                                TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Size Selection
                  if (availableSizes.isNotEmpty) ...[

                    const Text(
                      'Select Size',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.ink,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: availableSizes.map((size) {

                        final selected =
                            selectedSize == size;

                        return InkWell(
                          borderRadius:
                              BorderRadius.circular(12),
                          onTap: () {
                            setState(() {
                              selectedSize = size;
                            });
                          },

                          child: AnimatedContainer(
                            duration:
                                const Duration(milliseconds: 200),
                            width: 58,
                            height: 48,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.ink
                                  : Colors.white,
                              borderRadius:
                                  BorderRadius.circular(12),
                              border: Border.all(
                                color: selected
                                    ? AppColors.ink
                                    : AppColors.border,
                                width: 1.5,
                              ),
                              boxShadow: selected
                                  ? [
                                      BoxShadow(
                                        color: AppColors.ink
                                            .withValues(alpha: 0.15),
                                        blurRadius: 8,
                                        offset:
                                            const Offset(0, 3),
                                      ),
                                    ]
                                  : [],
                            ),

                            child: Text(
                              size,
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : AppColors.ink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 28),
                  ],

                  // Quantity
                  const Text(
                    'Quantity',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.ink,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.border,
                      ),
                    ),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        IconButton(
                          onPressed: quantity > 1
                              ? () {
                                  setState(() {
                                    quantity--;
                                  });
                                }
                              : null,
                          icon: const Icon(
                            Icons.remove_rounded,
                          ),
                        ),

                        Text(
                          '$quantity',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            setState(() {
                              quantity++;
                            });
                          },
                          icon: const Icon(
                            Icons.add_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Add to Cart
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: addProductToCart,
                      icon: const Icon(
                        Icons.shopping_bag_outlined,
                      ),
                      label: const Text(
                        'ADD TO CART',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.ink,
                        foregroundColor: Colors.white,
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
