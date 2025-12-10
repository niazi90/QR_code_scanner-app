import 'package:get/get.dart';
import 'package:qr_nexus/screens/home_screens.dart';

import '../screens/scanner_screen.dart';
import '../screens/result_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: '/',
      page: () => const HomeScreen(),
      transition: Transition.fade,
    ),
    GetPage(
      name: '/scanner',
      page: () => const ScannerScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: '/result',
      page: () => const ResultScreen(),
      transition: Transition.fade,
    ),
  ];
}