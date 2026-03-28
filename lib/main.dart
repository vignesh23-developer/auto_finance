import 'package:get/get.dart';
import 'utils/app_theme.dart';
import 'utils/app_state.dart';
import 'screens/login_screen.dart';
import 'screens/buying_screen.dart';
import 'screens/other_screens.dart';
import 'screens/selling_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/dashboard_screen.dart';
import 'package:get/state_manager.dart';
import 'package:provider/provider.dart';
import 'screens/add_vehicle_screen.dart';
import 'screens/vehicle_stock_screen.dart';

// lib/main.dart

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.secondary,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const RajAutoApp(),
    ),
  );
}

class RajAutoApp extends StatelessWidget {
  const RajAutoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Raj Auto Consultancy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/': (_) => const DashboardScreen(),
        '/stock': (_) => const VehicleStockScreen(),
        '/add-vehicle': (_) => const AddVehicleScreen(),
        '/selling': (_) => const SellingScreen(),
        '/buying': (_) => const BuyingScreen(),
        '/customers': (_) => const CustomersScreen(),
        '/expenses': (_) => const ExpensesScreen(),
        '/reports': (_) => const ReportsScreen(),
        '/employees': (_) => const EmployeesScreen(),
        '/settings': (_) => const SettingsScreen(),
      },
    );
  }
}
