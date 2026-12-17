import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/product_data.dart';
import '../../../models/product_model.dart';

class HomeController extends GetxController {
  // Controls the search input field
  final TextEditingController searchTextController = TextEditingController();

  // Reactive search query
  final RxString searchQuery = ''.obs;

  // Product categories
  final List<String> categories = [
    'All',
    'Men',
    'Women',
    'Shoes',
    'Gadgets',
    'Accessories',

  ];

  // Currently selected category
  final RxInt selectedCategoryIndex = 0.obs;

  // Update search query whenever user types
  void updateSearch(String value) {
    searchQuery.value = value;
  }

  // Clear search field
  void clearSearch() {
    searchTextController.clear();
    searchQuery.value = '';
  }

  // Select product category
  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }

  // All products
  final List<Product> products = sampleProducts;

  // Filter products by selected category and search query
  List<Product> get filteredProducts {
    final selectedCategory = categories[selectedCategoryIndex.value];

    return products.where((product) {
      final matchesCategory =
          selectedCategory == 'All' || product.category == selectedCategory;

      final matchesSearch = product.name.toLowerCase().contains(
        searchQuery.value.toLowerCase(),
      );

      return matchesCategory && matchesSearch;
    }).toList();
  }
}
