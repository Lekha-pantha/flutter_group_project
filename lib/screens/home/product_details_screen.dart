
import 'package:basket/screens/cart/controllers/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../models/product_model.dart';
import '../cart/controllers/cart_controller.dart';
// import '../cart/controllers/cart_screen.dart';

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

  late final CartController cartController;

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

    if (!Get.isRegistered<CartController>()) {
      Get.put(CartController(), permanent: true);
    }

    cartController = Get.find<CartController>();
  }

  void addProductToCart() {
    if (availableSizes.isNotEmpty && selectedSize == null) {
      Get.snackbar(
        'Select a size',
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
          title: const Text('Product Details'),
          backgroundColor: AppColors.bg,
          foregroundColor: AppColors.ink,
          elevation: 0,
          actions: [
            IconButton(
              onPressed: () {
                Get.to(() => CartScreen());
              },
              icon: const Icon(Icons.shopping_bag_outlined),
            ),
            const SizedBox(width: 8),
          ],
        ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product image
            Container(
              height: 350,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.network(
                  product.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 50,
                        color: AppColors.textMuted,
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Product information
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: AppColors.ink,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Text(
                        'Rs. ${product.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.ink,
                        ),
                      ),

                      if (product.oldPrice != null) ...[
                        const SizedBox(width: 10),
                        Text(
                          'Rs. ${product.oldPrice!.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppColors.textMuted,
                            decoration:
                                TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Size selection
                  if (availableSizes.isNotEmpty) ...[
                    const Text(
                      'Select Size',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.ink,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 10,
                      children: availableSizes.map((size) {
                        final isSelected = selectedSize == size;

                        return ChoiceChip(
                          label: Text(size),
                          selected: isSelected,
                          selectedColor: AppColors.ink,
                          backgroundColor: AppColors.surface,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : AppColors.ink,
                            fontWeight: FontWeight.w600,
                          ),
                          onSelected: (selected) {
                            setState(() {
                              selectedSize =
                                  selected ? size : null;
                            });
                          },
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 25),
                  ],

                  // Quantity selection
                  const Text(
                    'Quantity',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.ink,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      IconButton(
                        onPressed: quantity > 1
                            ? () {
                                setState(() {
                                  quantity--;
                                });
                              }
                            : null,
                        icon: const Icon(Icons.remove),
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
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Add to cart button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: addProductToCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.ink,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'ADD TO CART',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
