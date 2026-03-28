import '../utils/app_theme.dart';
import 'package:flutter/material.dart';
// lib/widgets/app_drawer.dart

class AppDrawer extends StatelessWidget {
  final String currentRoute;
  final VoidCallback onLogout;

  const AppDrawer(
      {super.key, required this.currentRoute, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.secondary,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            _DrawerHeader(),
            const SizedBox(height: 8),
            // Menu items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _DrawerSection(title: 'MAIN'),
                  _DrawerItem(
                      icon: Icons.dashboard_rounded,
                      label: 'Dashboard',
                      route: '/',
                      currentRoute: currentRoute),
                  // _DrawerItem(
                  //     icon: Icons.directions_car_rounded,
                  //     label: 'Vehicle Stock',
                  //     route: '/stock',
                  //     currentRoute: currentRoute),
                  // _DrawerItem(
                  //     icon: Icons.shopping_cart_rounded,
                  //     label: 'Buy Vehicle',
                  //     route: '/buying',
                  //     currentRoute: currentRoute),
                  // _DrawerItem(
                  //     icon: Icons.sell_rounded,
                  //     label: 'Sell Vehicle',
                  //     route: '/selling',
                  //     currentRoute: currentRoute),
                  const SizedBox(height: 4),
                  _DrawerSection(title: 'MANAGEMENT'),
                  _DrawerItem(
                      icon: Icons.people_rounded,
                      label: 'Customers',
                      route: '/customers',
                      currentRoute: currentRoute),
                  _DrawerItem(
                      icon: Icons.badge_rounded,
                      label: 'Employees',
                      route: '/employees',
                      currentRoute: currentRoute),
                  const SizedBox(height: 4),
                  _DrawerSection(title: 'FINANCE'),
                  _DrawerItem(
                      icon: Icons.account_balance_wallet_rounded,
                      label: 'Expenses / Ledger',
                      route: '/expenses',
                      currentRoute: currentRoute),
                  _DrawerItem(
                      icon: Icons.trending_up_rounded,
                      label: 'Reports',
                      route: '/reports',
                      currentRoute: currentRoute),
                  const SizedBox(height: 4),
                  _DrawerSection(title: 'SYSTEM'),
                  _DrawerItem(
                      icon: Icons.settings_rounded,
                      label: 'Settings',
                      route: '/settings',
                      currentRoute: currentRoute),
                ],
              ),
            ),
            // Footer
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Divider(color: AppColors.border),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [
                            AppColors.primary,
                            AppColors.primaryDark
                          ]),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Raj Kumar',
                                style: TextStyle(
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14)),
                            Text('Admin • 9876543210',
                                style: TextStyle(
                                    color: AppColors.textMuted, fontSize: 11)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.logout_rounded,
                            color: AppColors.danger, size: 20),
                        onPressed: onLogout,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.directions_car_rounded,
                color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('RAJ AUTO',
                  style: TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      letterSpacing: 1)),
              Text('Consultancy',
                  style: TextStyle(
                      color: AppColors.primary.withOpacity(0.9),
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close_rounded, color: AppColors.textMuted),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

class _DrawerSection extends StatelessWidget {
  final String title;
  const _DrawerSection({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 0, 6),
      child: Text(title,
          style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5)),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label, route, currentRoute;

  const _DrawerItem(
      {required this.icon,
      required this.label,
      required this.route,
      required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    final isActive = currentRoute == route;
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        if (!isActive) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? Border.all(color: AppColors.primary.withOpacity(0.3))
              : Border.all(color: Colors.transparent),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: isActive ? AppColors.primary : AppColors.textMuted,
                size: 20),
            const SizedBox(width: 14),
            Text(label,
                style: TextStyle(
                    color: isActive ? AppColors.text : AppColors.textMuted,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 14)),
            if (isActive) ...[
              const Spacer(),
              Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                      color: AppColors.primary, shape: BoxShape.circle)),
            ],
          ],
        ),
      ),
    );
  }
}
