
class Product {
  final int id;
  final String name;
  final String category;
  final String image;
  final double price;
  final double? oldPrice;
  final bool isNew;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    this.oldPrice,
    this.isNew = false,
  });
}
