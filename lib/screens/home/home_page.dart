
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:basket/core/app_colors.dart';
import 'package:basket/screens/cart/controllers/cart_screen.dart';
import 'package:basket/screens/wishlist/wishlist_screen.dart';

import 'controllers/home_controller.dart';
import 'widgets/home_header.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/promo_banner.dart';
import 'widgets/category_section.dart';
import 'widgets/product_section.dart';
import 'widgets/custom_bottom_navbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeController controller;

  final ScrollController _scrollController = ScrollController();

  final GlobalKey _categoryKey = GlobalKey();

  int selectedIndex = 2;

  @override
  void initState() {
    super.initState();
    controller = Get.put(HomeController());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    Get.delete<HomeController>();
    super.dispose();
  }

  // Scroll to Categories
  void scrollToCategories() {
    final categoryContext = _categoryKey.currentContext;

    if (categoryContext != null) {
      Scrollable.ensureVisible(
        categoryContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  // Scroll to Home top
  void scrollToHome() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  // Handle bottom navigation clicks
  void handleNavigation(int index) {
    setState(() {
      selectedIndex = index;
    });

    switch (index) {
      case 0:
        scrollToCategories();
        break;

      case 1:
        Get.to(() => WishlistScreen())?.then((_) {
          if (mounted) {
            setState(() => selectedIndex = 2);
          }
        });
        break;

      case 2:
        scrollToHome();
        break;

      case 3:
        Get.to(() => CartScreen())?.then((_) {
          if (mounted) {
            setState(() => selectedIndex = 2);
          }
        });
        break;

      case 4:
        Get.snackbar(
          'Profile',
          'Profile page coming soon!',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(12),
        );

        setState(() {
          selectedIndex = 2;
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,

      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),

              const SizedBox(height: 25),

              HomeSearchBar(
                controller: controller,
              ),

              const SizedBox(height: 20),

              const PromoBanner(),

              const SizedBox(height: 25),

              // Categories section
              KeyedSubtree(
                key: _categoryKey,
                child: CategorySection(
                  controller: controller,
                ),
              ),

              const SizedBox(height: 25),

              ProductSection(
                controller: controller,
              ),

              const SizedBox(height: 30),

              const Text(
                'Discover your style.',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.ink,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Your fashion journey starts here.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // Clickable animated bottom navigation
      bottomNavigationBar: CustomBottomNavbar(
        selectedIndex: selectedIndex,
        onItemSelected: handleNavigation,
      ),
    );
  }
}
