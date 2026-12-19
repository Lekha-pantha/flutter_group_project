
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/app_theme.dart';
import 'screens/splash/splash_page.dart';

import 'screens/cart/controllers/cart_controller.dart';
import 'screens/wishlist/wishlist_controller.dart';
import 'screens/home/controllers/home_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Register controllers globally
  Get.put(CartController(), permanent: true);
  Get.put(WishlistController(), permanent: true);
  Get.put(HomeController(), permanent: true);

  runApp(const PoshakApp());
}

class PoshakApp extends StatelessWidget {
  const PoshakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Poshak',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashPage(),
    );
  }
}
