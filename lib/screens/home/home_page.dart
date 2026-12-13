
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import 'controllers/home_controller.dart';
import 'widgets/home_header.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/promo_banner.dart';
import 'widgets/category_section.dart';
import 'widgets/product_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeController controller;

  @override
  void initState() {
    super.initState();

    // Initialize GetX controller
    controller = Get.put(HomeController());
  }

  @override
  void dispose() {
    // Remove controller when leaving HomePage
    Get.delete<HomeController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Home Header
              const HomeHeader(),

              const SizedBox(height: 25),

              // Search Bar
              HomeSearchBar(
                controller: controller,
              ),

              const SizedBox(height: 20),

              // Promotional Banner
              const PromoBanner(),
              const SizedBox(height: 25),

              // Category Section
              CategorySection(controller: controller),
              const SizedBox(height: 25),

              // Product Section
              ProductSection(controller: controller),
              const SizedBox(height: 30),

              // Temporary content placeholder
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
            ],
          ),
        ),
      ),
    );
  }
}
