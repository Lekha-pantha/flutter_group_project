
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/app_colors.dart';
import '../screens/home/home_page.dart';
import '../screens/shop/shop_screen.dart';
import '../screens/wishlist/wishlist_screen.dart';
import '../screens/cart/controllers/cart_screen.dart';

import 'controllers/bottom_nav_controller.dart';
import 'widgets/bottom_nav_bar.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late final BottomNavController controller;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    // Register bottom navigation controller
    controller = Get.isRegistered<BottomNavController>()
        ? Get.find<BottomNavController>()
        : Get.put(BottomNavController());

    // Main navigation pages
    pages = [
      const HomePage(),
      const ShopScreen(),
      WishlistScreen(),
      CartScreen(),
      const ProfilePlaceholder(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,

      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
      ),

      // One persistent bottom navigation bar
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}

class ProfilePlaceholder extends StatelessWidget {
  const ProfilePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,
      ),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person_outline,
              size: 70,
              color: AppColors.gold,
            ),
            SizedBox(height: 15),
            Text(
              'Profile Coming Soon!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
