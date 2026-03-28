import '../models/models.dart';
import 'dashboard_screen.dart';
import '../utils/app_theme.dart';
import '../utils/app_state.dart';
import '../widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/common_widgets.dart';
// lib/screens/vehicle_stock_screen.dart

class VehicleStockScreen extends StatefulWidget {
  const VehicleStockScreen({super.key});
  @override
  State<VehicleStockScreen> createState() => _VehicleStockScreenState();
}

class _VehicleStockScreenState extends State<VehicleStockScreen> {
  String _filter = 'All';
  String _search = '';
  bool _gridView = true;
  final _searchCtrl = TextEditingController();
  final _types = [
    'All',
    'Two Wheeler',
    'Three Wheeler',
    'Four Wheeler',
    'Commercial'
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final filtered = state.availableVehicles.where((v) {
      final matchType = _filter == 'All' || v.type == _filter;
      final matchSearch = _search.isEmpty ||
          '${v.brand} ${v.model}'.toLowerCase().contains(_search.toLowerCase());
      return matchType && matchSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text('Vehicle Stock'),
        leading: Builder(
            builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(ctx).openDrawer())),
        actions: [
          IconButton(
              icon: Icon(_gridView
                  ? Icons.view_list_rounded
                  : Icons.grid_view_rounded),
              onPressed: () => setState(() => _gridView = !_gridView)),
          IconButton(
              icon: const Icon(Icons.add_rounded),
              onPressed: () => Navigator.pushNamed(context, '/add-vehicle')),
        ],
      ),
      drawer: AppDrawer(
          currentRoute: '/stock',
          onLogout: () => Navigator.pushReplacementNamed(context, '/login')),
      body: Column(
        children: [
          // Search & Filter
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _search = v),
              style: const TextStyle(color: AppColors.text),
              decoration: InputDecoration(
                hintText: 'Search brand, model...',
                prefixIcon: const Icon(Icons.search,
                    color: AppColors.textMuted, size: 20),
                suffixIcon: _search.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear,
                            color: AppColors.textMuted, size: 18),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _search = '');
                        })
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Type filter chips
          SizedBox(
            height: 36,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _types.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final t = _types[i];
                final active = _filter == t;
                return GestureDetector(
                  onTap: () => setState(() => _filter = t),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : AppColors.card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: active ? AppColors.primary : AppColors.border),
                    ),
                    child: Text(t,
                        style: TextStyle(
                            color: active ? Colors.white : AppColors.textMuted,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(children: [
              Text('${filtered.length} vehicles available',
                  style: const TextStyle(
                      color: AppColors.textMuted, fontSize: 12)),
            ]),
          ),
          const SizedBox(height: 8),

          // Vehicle list/grid
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        Icon(Icons.directions_car_outlined,
                            color: AppColors.textMuted, size: 60),
                        SizedBox(height: 12),
                        Text('No vehicles found',
                            style: TextStyle(
                                color: AppColors.textMuted, fontSize: 16)),
                      ]))
                : _gridView
                    ? GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 0.75),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) =>
                            _VehicleGridCard(vehicle: filtered[i]),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) =>
                            _VehicleListCard(vehicle: filtered[i]),
                      ),
          ),
        ],
      ),
    );
  }
}

class _VehicleGridCard extends StatelessWidget {
  final Vehicle vehicle;
  const _VehicleGridCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showVehicleDetail(context, vehicle),
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo area
            Container(
              height: 110,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.cardLight,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Stack(
                children: [
                  Center(
                      child: Icon(vehicleIcon(vehicle.type),
                          color: AppColors.primary.withOpacity(0.6), size: 50)),
                  Positioned(
                      top: 8,
                      right: 8,
                      child: StatusBadge(
                        label:
                            vehicle.insurance == 'Yes' ? 'Insured' : 'No Ins.',
                        color: vehicle.insurance == 'Yes'
                            ? AppColors.success
                            : AppColors.danger,
                      )),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${vehicle.brand} ${vehicle.model}',
                        style: const TextStyle(
                            color: AppColors.text,
                            fontWeight: FontWeight.w700,
                            fontSize: 13),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text('${vehicle.year} · ${vehicle.ownerType} Owner',
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 11)),
                    Text(vehicle.fuel,
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 11)),
                    const SizedBox(height: 6),
                    Text(formatCurrencyFull(vehicle.sellPrice),
                        style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 14)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(
                          child: GestureDetector(
                        onTap: () => _showVehicleDetail(context, vehicle),
                        child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            decoration: BoxDecoration(
                                color: AppColors.cardLight,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppColors.border)),
                            child: const Center(
                                child: Text('View',
                                    style: TextStyle(
                                        color: AppColors.textMuted,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)))),
                      )),
                      const SizedBox(width: 6),
                      Expanded(
                          child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/selling',
                            arguments: vehicle),
                        child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(8)),
                            child: const Center(
                                child: Text('Sell',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700)))),
                      )),
                    ]),
                  ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleListCard extends StatelessWidget {
  final Vehicle vehicle;
  const _VehicleListCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => _showVehicleDetail(context, vehicle),
      child: Row(children: [
        Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14)),
            child: Icon(vehicleIcon(vehicle.type),
                color: AppColors.primary, size: 26)),
        const SizedBox(width: 14),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${vehicle.brand} ${vehicle.model}',
              style: const TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w700,
                  fontSize: 14)),
          Text(
              '${vehicle.year} · ${vehicle.fuel} · ${(vehicle.km / 1000).toStringAsFixed(0)}k km',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
          const SizedBox(height: 4),
          Wrap(spacing: 4, children: [
            StatusBadge(
                label: 'Challan: ${vehicle.challan}',
                color: vehicle.challan == 'Yes'
                    ? AppColors.danger
                    : AppColors.success),
            StatusBadge(
                label: 'NOC: ${vehicle.noc}',
                color: vehicle.noc == 'Yes'
                    ? AppColors.success
                    : AppColors.danger),
          ]),
        ])),
        const SizedBox(width: 8),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(formatCurrencyFull(vehicle.sellPrice),
              style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: 15)),
          const SizedBox(height: 8),
          Row(children: [
            GestureDetector(
              onTap: () => _showVehicleDetail(context, vehicle),
              child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: AppColors.cardLight,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.border)),
                  child: const Icon(Icons.visibility_rounded,
                      size: 16, color: AppColors.textMuted)),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: () =>
                  Navigator.pushNamed(context, '/selling', arguments: vehicle),
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8)),
                  child: const Text('Sell',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700))),
            ),
          ]),
        ]),
      ]),
    );
  }
}

void _showVehicleDetail(BuildContext context, Vehicle v) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          children: [
            Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2))),
            Expanded(
                child: ListView(
              controller: ctrl,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
              children: [
                // Header
                Container(
                    height: 160,
                    decoration: BoxDecoration(
                        color: AppColors.cardLight,
                        borderRadius: BorderRadius.circular(16)),
                    child: Center(
                        child: Icon(vehicleIcon(v.type),
                            color: AppColors.primary, size: 70))),
                const SizedBox(height: 16),
                Text('${v.brand} ${v.model}',
                    style: const TextStyle(
                        color: AppColors.text,
                        fontWeight: FontWeight.w900,
                        fontSize: 22)),
                Text('${v.year} · ${v.type} · ${v.fuel}',
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 14)),
                const SizedBox(height: 16),
                _detailGrid(v),
                const SizedBox(height: 16),
                _docStatus(v),
                const SizedBox(height: 20),
                Row(children: [
                  Expanded(
                      child: OutlinedButton.icon(
                          icon: const Icon(Icons.edit_rounded, size: 16),
                          label: const Text('Edit'),
                          style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.text,
                              side: const BorderSide(color: AppColors.border),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14)),
                          onPressed: () {})),
                  const SizedBox(width: 12),
                  Expanded(
                      child: ElevatedButton.icon(
                          icon: const Icon(Icons.sell_rounded, size: 16),
                          label: const Text('Sell Vehicle'),
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushNamed(context, '/selling',
                                arguments: v);
                          })),
                ]),
              ],
            )),
          ],
        ),
      ),
    ),
  );
}

Widget _detailGrid(Vehicle v) {
  final items = [
    ['KM Driven', '${v.km.toStringAsFixed(0)} km'],
    ['Owner', '${v.ownerType} Owner'],
    ['Tyre Status', v.tyreStat],
    ['RC Type', v.rcType],
    ['Buy Price', formatCurrencyFull(v.buyPrice)],
    ['Sell Price', formatCurrencyFull(v.sellPrice)],
    ['Profit', formatCurrencyFull(v.profit)],
    ['Added', v.addedDate],
  ];
  return GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    childAspectRatio: 2.8,
    crossAxisSpacing: 10,
    mainAxisSpacing: 8,
    children: items
        .map((item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(item[0],
                        style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 10,
                            fontWeight: FontWeight.w600)),
                    Text(item[1],
                        style: const TextStyle(
                            color: AppColors.text,
                            fontSize: 13,
                            fontWeight: FontWeight.w700)),
                  ]),
            ))
        .toList(),
  );
}

Widget _docStatus(Vehicle v) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Documents',
          style: TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w700,
              fontSize: 15)),
      const SizedBox(height: 12),
      Row(children: [
        _docBadge(
            'Challan',
            v.challan == 'No',
            v.challan == 'Yes'
                ? 'Yes (${formatCurrencyFull(v.challanAmt ?? 0)})'
                : 'Clear'),
        const SizedBox(width: 8),
        _docBadge('Insurance', v.insurance == 'Yes', v.insurance),
        const SizedBox(width: 8),
        _docBadge('NOC', v.noc == 'Yes',
            v.noc == 'No' ? 'No (${v.nocBank ?? ""})' : 'Yes'),
      ]),
    ]),
  );
}

Widget _docBadge(String label, bool ok, String sub) {
  return Expanded(
      child: Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: (ok ? AppColors.success : AppColors.danger).withOpacity(0.1),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(
          color: (ok ? AppColors.success : AppColors.danger).withOpacity(0.3)),
    ),
    child: Column(children: [
      Icon(ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
          color: ok ? AppColors.success : AppColors.danger, size: 20),
      const SizedBox(height: 4),
      Text(label,
          style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.w600)),
      Text(sub,
          style: TextStyle(
              color: ok ? AppColors.success : AppColors.danger,
              fontSize: 11,
              fontWeight: FontWeight.w700),
          textAlign: TextAlign.center),
    ]),
  ));
}
