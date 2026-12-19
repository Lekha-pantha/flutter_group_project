
import 'package:get/get.dart';

class BottomNavController extends GetxController {

  // Currently selected bottom navigation index
  final RxInt selectedIndex = 0.obs;

  // Total number of bottom navigation items
  static const int totalTabs = 5;

  // Change the selected navigation tab
  void changeTab(int index) {

    // Prevent invalid tab selection
    if (index >= 0 && index < totalTabs) {
      selectedIndex.value = index;
    }
  }
}
