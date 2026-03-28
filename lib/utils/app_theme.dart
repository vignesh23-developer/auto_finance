import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// lib/utils/app_theme.dart

class AppColors {
  static const Color primary = Color(0xFFFF6B2C);
  static const Color primaryDark = Color(0xFFE85A1B);
  static const Color scaffold = Color(0xFF0D1117);
  static const Color card = Color(0xFF161B27);
  static const Color cardLight = Color(0xFF1E2536);
  static const Color secondary = Color(0xFF1A1F2E);
  static const Color border = Color(0xFF2A3144);
  static const Color text = Color(0xFFE8ECF4);
  static const Color textMuted = Color(0xFF8892A4);
  static const Color success = Color(0xFF22C55E);
  static const Color danger = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.scaffold,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.info,
        surface: AppColors.card,
        error: AppColors.danger,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: AppColors.text,
        displayColor: AppColors.text,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          color: AppColors.text,
          fontWeight: FontWeight.w800,
          fontSize: 18,
        ),
        iconTheme: const IconThemeData(color: AppColors.text),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.secondary,
        width: 285,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.secondary,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      // cardTheme: CardTheme(
      //   color: AppColors.card,
      //   elevation: 0,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(16),
      //     side: const BorderSide(color: AppColors.border, width: 1),
      //   ),
      //   margin: const EdgeInsets.symmetric(vertical: 6),
      // ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        labelStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 15),
          elevation: 0,
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.border, thickness: 1),
    );
  }
}

class AppConstants {
  static const List<String> vehicleTypes = ['Two Wheeler', 'Three Wheeler', 'Four Wheeler', 'Commercial'];
  static const List<String> vehicleBrands = ['Maruti Suzuki','Hyundai','Tata','Honda','Toyota','Mahindra','Kia','Ford','Renault','Volkswagen','Hero','Bajaj','TVS','Royal Enfield','Yamaha','Suzuki','Piaggio','Ather','Tata Ace','Ashok Leyland','Eicher'];
  static const List<String> fuelTypes = ['Petrol', 'Diesel', 'CNG', 'Electric', 'Hybrid', 'LPG'];
  static const List<String> ownerTypes = ['Single', 'Second', 'Third', 'Fourth'];
  static const List<String> tyreStatus = ['Very Good', 'Good', 'Medium', 'Poor'];
  static const List<String> rcTypes = ['Card', 'Paper'];
  static const List<String> types = ['Expense', 'Income'];

  static const List<String> paymentTypes = ['Cash', 'Bank Transfer',];
  static const List<String> expenseCategories = [ 'Electrical Work', 'Vehicle Transport', 'Fuel', 'Maintenance', 'Advertisement', 'Miscellaneous','General Service','Tire Changes','body Polishing'];
}
