
import 'package:basket/screens/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/app_colors.dart';
import '../screens/home/home_page.dart';
import '../screens/cart/controllers/cart_screen.dart';

import 'controllers/bottom_nav_controller.dart';
import 'widgets/bottom_nav_bar.dart';

import '../screens/shop/shop_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  late final BottomNavController controller;

  @override
void initState() {
  super.initState();

  // Register Bottom Navigation Controller
  controller = Get.put(BottomNavController());

  // Register Home Controller
  if (!Get.isRegistered<HomeController>()) {
    Get.put(HomeController());
  }
}

  // All five navigation screens
  final List<Widget> pages = [
  const HomePage(),
  const ShopScreen(),
  const WishlistPlaceholder(),
  CartScreen(),
  const ProfilePlaceholder(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
      ),

      // Reusable bottom navigation bar
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}

// Temporary Shop Screen
class ShopPlaceholder extends StatelessWidget {
  const ShopPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PlaceholderScreen(
      title: 'Shop',
      icon: Icons.shopping_bag_outlined,
      message: 'Explore our latest products.',
    );
  }
}

// Temporary Wishlist Screen
class WishlistPlaceholder extends StatelessWidget {
  const WishlistPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PlaceholderScreen(
      title: 'Wishlist',
      icon: Icons.favorite_border,
      message: 'Your favourite products will appear here.',
    );
  }
}

// Temporary Profile Screen
class ProfilePlaceholder extends StatelessWidget {
  const ProfilePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PlaceholderScreen(
      title: 'Profile',
      icon: Icons.person_outline,
      message: 'Manage your account here.',
    );
  }
}

// Reusable placeholder UI
class _PlaceholderScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final String message;

  const _PlaceholderScreen({
    required this.title,
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 65,
              color: AppColors.gold,
            ),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: const TextStyle(
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
