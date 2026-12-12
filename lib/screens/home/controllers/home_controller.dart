
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  // Controls the search input field
  final TextEditingController searchTextController =
      TextEditingController();

  // Reactive search query
  final RxString searchQuery = ''.obs;

  // Update search query whenever user types
  void updateSearch(String value) {
    searchQuery.value = value;
  }

  // Clear search field
  void clearSearch() {
    searchTextController.clear();
    searchQuery.value = '';
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }
}
