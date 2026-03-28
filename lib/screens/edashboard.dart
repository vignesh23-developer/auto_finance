import 'dart:io'; 
import 'selling_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:raj_auto/utils/app_theme.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:raj_auto/screens/other_screens.dart';
import 'package:raj_auto/screens/dashboard_screen.dart';
import 'package:raj_auto/screens/vehicle_stock_screen.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';










// 👉 Your Screens

class Dashboard extends StatefulWidget {
  final int initialIndex;
  const Dashboard({super.key, this.initialIndex = 0});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late int _selectedIndex;
  DateTime? _lastBackPressed;

  // 🔥 ALL SCREENS ARRAY
  final List<Widget> _screens = const [
DashboardScreen(),
  VehicleStockScreen(),
SellingScreen(),
ExpensesScreen(),
ReportsScreen()

  ];

  @override
  void initState() {
    super.initState();

    final args = Get.arguments;

    if (args is int && args >= 0 && args < _screens.length) {
      _selectedIndex = args;
    } else {
      _selectedIndex = widget.initialIndex;
    }
  }

  // 🔥 TAB CHANGE
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // 🔥 BACK BUTTON HANDLE
  Future<bool> _onWillPop() async {
    if (_selectedIndex != 0) {
      setState(() {
        _selectedIndex = 0;
      });
      return false;
    }

    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;

      // BotToast.showText(
      //   text: 'Press back again to exit',
      //   contentColor: Colors.black.withOpacity(0.6),
      //   textStyle: TextStyle(color: Colors.white, fontSize: 14.sp),
      // );
      return false;
    }

    if (Platform.isAndroid) {
      SystemNavigator.pop();
    } else {
      exit(0);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        // 🔥 SCREEN CALL BY INDEX
        body: IndexedStack(
          index: _selectedIndex,
          children: _screens,
        ),

        // 🔥 BOTTOM NAVIGATION
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,

          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.directions_car),
              label: "Stock",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.sell),
              label: "Sell",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: "Expenses",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: "Reports",
            ),
          ],
        ),
      ),
    );
  }
}