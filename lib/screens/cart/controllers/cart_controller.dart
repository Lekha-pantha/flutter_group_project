
import 'package:get/get.dart';

import '../../../models/product_model.dart';

class CartItem {
  final Product product;
  final String? selectedSize;
  final int quantity;

  const CartItem({
    required this.product,
    this.selectedSize,
    required this.quantity,
  });
}

class CartController extends GetxController {
  final RxList<CartItem> cartItems = <CartItem>[].obs;

  void addToCart({
    required Product product,
    required int quantity,
    String? size,
  }) {
    final existingIndex = cartItems.indexWhere(
          (item) =>
      item.product.id == product.id &&
          item.selectedSize == size,
    );

    if (existingIndex != -1) {
      final existingItem = cartItems[existingIndex];

      cartItems[existingIndex] = CartItem(
        product: product,
        selectedSize: size,
        quantity: existingItem.quantity + quantity,
      );
    } else {
      cartItems.add(
        CartItem(
          product: product,
          selectedSize: size,
          quantity: quantity,
        ),
      );
    }
  }

  void increaseQuantity(int index) {
    final item = cartItems[index];

    cartItems[index] = CartItem(
      product: item.product,
      selectedSize: item.selectedSize,
      quantity: item.quantity + 1,
    );
  }

  void decreaseQuantity(int index) {
    final item = cartItems[index];

    if (item.quantity > 1) {
      cartItems[index] = CartItem(
        product: item.product,
        selectedSize: item.selectedSize,
        quantity: item.quantity - 1,
      );
    }
  }

  void removeItem(int index) {
    cartItems.removeAt(index);
  }

  void clearCart() {
    cartItems.clear();
  }

  int get totalItems {
    return cartItems.fold(
      0,
          (total, item) => total + item.quantity,
    );
  }

  double get totalPrice {
    return cartItems.fold(
      0,
          (total, item) =>
      total + (item.product.price * item.quantity),
    );
  }
}
