import 'package:flutter/material.dart';
import 'package:helping_hand/screens/splash_screen.dart';
import 'package:helping_hand/theme/app_theme.dart';
import 'screens/home_page.dart';
import 'screens/qr_scanner_page.dart';
import 'screens/page3.dart';
import 'screens/page4.dart';
import 'screens/page5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Helping Hand',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    HomePage(),
    QRScannerPage(),
    Page3(),
    Page4(),
    Page5(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppThemeColor.primaryColor,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppThemeColor.backGroundColor,
        unselectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home,), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.safety_check), label: 'Rules'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail_outlined), label: 'Contact Us'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'Get QR'),
        ],
      ),
    );
  }
}

// flutter_launcher_icons:
// image_path: "assets/hh_logo1.jpg"
//
// android: "launcher_icon"
// image_path_android: "assets/hh_logo1.jpg"
// min_sdk_android: 21 # android min sdk min:16, default 21
// #  adaptive_icon_background: "assets/hh_logo.jpg"
// #  adaptive_icon_foreground: "assets/hh_logo.jpg"
// # adaptive_icon_foreground_inset: 16
// # adaptive_icon_monochrome: "assets/icon/monochrome.png"
//
// ios: true
// # image_path_ios: "assets/icon/icon.png"
// remove_alpha_ios: true