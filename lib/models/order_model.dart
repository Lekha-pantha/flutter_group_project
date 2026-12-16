enum PaymentMethod { cashOnDelivery, esewa }

extension PaymentMethodLabel on PaymentMethod {
  String get label => switch (this) {
        PaymentMethod.cashOnDelivery => 'Cash on Delivery',
        PaymentMethod.esewa => 'eSewa',
      };
}

class OrderItem {
  final int productId;
  final String name;
  final String image;
  final String? size;
  final double unitPrice;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.name,
    required this.image,
    required this.unitPrice,
    required this.quantity,
    this.size,
  });

  double get lineTotal => unitPrice * quantity;
}

class CustomerDetails {
  final String fullName;
  final String phone;
  final String? email;
  final String districtCity;
  final String fullAddress;
  final String? notes;

  const CustomerDetails({
    required this.fullName,
    required this.phone,
    required this.districtCity,
    required this.fullAddress,
    this.email,
    this.notes,
  });

  String get deliveryAddress => '$fullAddress, $districtCity';
}

class OrderModel {
  final String id;
  final CustomerDetails customer;
  final List<OrderItem> items;
  final PaymentMethod paymentMethod;
  final DateTime placedAt;

  const OrderModel({
    required this.id,
    required this.customer,
    required this.items,
    required this.paymentMethod,
    required this.placedAt,
  });

  double get totalAmount =>
      items.fold(0.0, (sum, item) => sum + item.lineTotal);

  int get totalQuantity => items.fold(0, (sum, item) => sum + item.quantity);
}
