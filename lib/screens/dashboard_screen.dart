import '../utils/app_theme.dart';
import '../utils/app_state.dart';
import '../widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/common_widgets.dart';
// lib/screens/dashboard_screen.dart

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final available = state.availableVehicles;
    final sold = state.soldVehicles;
    final todaySell = sold
        .where((v) => v.soldDate == DateTime.now().toString().substring(0, 10))
        .fold(0.0, (s, v) => s + v.sellPrice);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text('RAJ AUTO'),
        backgroundColor: AppColors.secondary,
        leading: Builder(
            builder: (ctx) => IconButton(
                  icon: const Icon(Icons.menu_rounded),
                  onPressed: () => Scaffold.of(ctx).openDrawer(),
                )),
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          const SizedBox(width: 4),
        ],
      ),
      drawer: AppDrawer(
          currentRoute: '/',
          onLogout: () => Navigator.pushReplacementNamed(context, '/login')),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {},
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          children: [
            // Greeting
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Good morning,',
                      style:
                          TextStyle(color: AppColors.textMuted, fontSize: 13)),
                  Text('${state.user.name} 👋',
                      style: const TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w800,
                          fontSize: 20)),
                ]),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: AppColors.primary.withOpacity(0.3)),
                  ),
                  child: Text(state.user.role,
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Stats Row 1
            Row(children: [
              Expanded(
                  child: StatCard(
                      label: 'Available',
                      value: '${available.length}',
                      icon: Icons.directions_car,
                      color: AppColors.success,
                      sub: 'Vehicles')),
              const SizedBox(width: 10),
              Expanded(
                  child: StatCard(
                      label: 'Sold',
                      value: '${sold.length}',
                      icon: Icons.check_circle_rounded,
                      color: AppColors.info,
                      sub: 'Total')),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                  child: StatCard(
                      label: "Today's Sale",
                      value: formatCurrency(todaySell),
                      icon: Icons.today_rounded,
                      color: AppColors.primary)),
              const SizedBox(width: 10),
              Expanded(
                  child: StatCard(
                    value: '',
                      label: 'Net Profit',
                      // value: formatCurrency(state.netProfit),
                      icon: Icons.trending_up_rounded,
                      color: AppColors.success)),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                  child: StatCard(
                      label: 'Total Revenue',
                      value: formatCurrency(state.totalRevenue),
                      icon: Icons.monetization_on_rounded,
                      color: AppColors.warning)),
              const SizedBox(width: 10),
              Expanded(
                  child: StatCard(
                      label: 'Expenses',
                      value: formatCurrency(state.totalExpenses),
                      icon: Icons.receipt_long_rounded,
                      color: AppColors.danger)),
            ]),
            const SizedBox(height: 16),

            // Quick Actions
            SectionTitle('Quick Actions'),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.1,
              children: [

                _QuickAction(
                    icon: Icons.sell_rounded,
                    label: 'Sell Vehicle',
                    color: AppColors.success,
                    onTap: () => Navigator.pushNamed(context, '/selling')),
                _QuickAction(
                    icon: Icons.shopping_cart_rounded,
                    label: 'Buy Vehicle',
                    color: AppColors.info,
                    onTap: () => Navigator.pushNamed(context, '/buying')),
                _QuickAction(
                    icon: Icons.people_rounded,
                    label: 'Customers',
                    color: AppColors.warning,
                    onTap: () => Navigator.pushNamed(context, '/customers')),
                

              ],
            ),
            const SizedBox(height: 16),

            // Recent Stock
            SectionTitle('Recent Stock',
                trailing: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/stock'),
                  child: const Text('View All',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600)),
                )),
            ...available.take(3).map((v) => AppCard(
                  onTap: () => Navigator.pushNamed(context, '/stock'),
                  child: Row(
                    children: [
                      Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(14)),
                          child: Icon(vehicleIcon(v.type),
                              color: AppColors.primary, size: 24)),
                      const SizedBox(width: 14),
                      Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Text('${v.brand} ${v.model}',
                                style: const TextStyle(
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14)),
                            Text(
                                '${v.year} · ${v.fuel} · ${(v.km / 1000).toStringAsFixed(0)}k km',
                                style: const TextStyle(
                                    color: AppColors.textMuted, fontSize: 12)),
                          ])),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(formatCurrencyFull(v.sellPrice),
                                style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15)),
                            const StatusBadge(
                                label: 'Available', color: AppColors.success),
                          ]),
                    ],
                  ),
                )),
          ],
        ),
      ),

    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _QuickAction(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 20)),
          const SizedBox(height: 8),
          Text(label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}


