import 'dart:math';

import 'package:get/get.dart';

import '../../../models/order_model.dart';
import '../../cart/controllers/cart_controller.dart';

class OrderController extends GetxController {
  final RxList<OrderModel> orders = <OrderModel>[].obs;

  final _random = Random();

  static OrderController ensure() => Get.isRegistered<OrderController>()
      ? Get.find<OrderController>()
      : Get.put(OrderController(), permanent: true);

  List<OrderItem> snapshotCart(List<CartItem> cart) => cart
      .map(
        (c) => OrderItem(
          productId: c.product.id,
          name: c.product.name,
          image: c.product.image,
          size: c.selectedSize,
          unitPrice: c.product.price,
          quantity: c.quantity,
        ),
      )
      .toList(growable: false);

  OrderModel? placeCodOrder({
    required CustomerDetails customer,
    required List<CartItem> cart,
  }) {
    if (cart.isEmpty) return null;

    final order = OrderModel(
      id: _newId(),
      customer: customer,
      items: snapshotCart(cart),
      paymentMethod: PaymentMethod.cashOnDelivery,
      placedAt: DateTime.now(),
    );
    orders.add(order);
    return order;
  }

  String _newId() {
    final now = DateTime.now();
    final date = '${now.year}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}';
    String id;
    do {
      id = 'PSK-$date-${1000 + _random.nextInt(9000)}';
    } while (orders.any((o) => o.id == id));
    return id;
  }
}
