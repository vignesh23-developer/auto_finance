import '../models/models.dart';
import 'dashboard_screen.dart';
import '../utils/app_theme.dart';
import '../utils/app_state.dart';
import '../widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/common_widgets.dart';
// lib/screens/expenses_screen.dart

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});
  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final filtered = state.expenses
        .where((e) => _filter == 'All' || e.type == _filter)
        .toList();
    final shopTotal = state.expenses
        .where((e) => e.type == 'Shop')
        .fold(0.0, (s, e) => s + e.amount);
    final vehTotal = state.expenses
        .where((e) => e.type == 'Vehicle')
        .fold(0.0, (s, e) => s + e.amount);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text('Expenses / Ledger'),
        leading: Builder(
            builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(ctx).openDrawer())),
        actions: [
          IconButton(
              icon: const Icon(Icons.add_rounded),
              onPressed: () => _showAddExpense(context))
        ],
      ),
      drawer: AppDrawer(
          currentRoute: '/expenses',
          onLogout: () => Navigator.pushReplacementNamed(context, '/login')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        children: [
          Row(children: [
            Expanded(
                child: StatCard(
                    label: 'Shop Expenses',
                    value: formatCurrencyFull(shopTotal),
                    icon: Icons.store_rounded,
                    color: AppColors.warning)),
            const SizedBox(width: 10),
            Expanded(
                child: StatCard(
                    label: 'Vehicle Expenses',
                    value: formatCurrencyFull(vehTotal),
                    icon: Icons.directions_car_rounded,
                    color: AppColors.info)),
          ]),
          const SizedBox(height: 10),
          StatCard(
              label: 'Total Expenses',
              value: formatCurrencyFull(shopTotal + vehTotal),
              icon: Icons.receipt_long_rounded,
              color: AppColors.danger),
          const SizedBox(height: 16),
          Row(
              children: ['All', 'Shop', 'Vehicle']
                  .map((t) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () => setState(() => _filter = t),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                                color: _filter == t
                                    ? AppColors.primary
                                    : AppColors.card,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: _filter == t
                                        ? AppColors.primary
                                        : AppColors.border)),
                            child: Text(t,
                                style: TextStyle(
                                    color: _filter == t
                                        ? Colors.white
                                        : AppColors.textMuted,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13)),
                          ),
                        ),
                      ))
                  .toList()),
          const SizedBox(height: 12),
          ...filtered.map((e) {
            final veh = e.vehicleId != null
                ? state.vehicles.firstWhere((v) => v.id == e.vehicleId,
                    orElse: () => state.vehicles.first)
                : null;
            return AppCard(
                child: Row(children: [
              Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                      color: (e.type == 'Shop'
                              ? AppColors.warning
                              : AppColors.info)
                          .withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(
                      e.type == 'Shop'
                          ? Icons.store_rounded
                          : Icons.directions_car_rounded,
                      color:
                          e.type == 'Shop' ? AppColors.warning : AppColors.info,
                      size: 22)),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(e.category,
                        style: const TextStyle(
                            color: AppColors.text,
                            fontWeight: FontWeight.w700,
                            fontSize: 14)),
                    Text(
                        e.date +
                            (veh != null ? ' · ${veh.brand} ${veh.model}' : ''),
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 12)),
                    if (e.note?.isNotEmpty == true)
                      Text(e.note!,
                          style: const TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 11,
                              fontStyle: FontStyle.italic)),
                  ])),
              Text('-${formatCurrencyFull(e.amount)}',
                  style: const TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.w800,
                      fontSize: 15)),
            ]));
          }),
        ],
      ),

    );
  }

  void _showAddExpense(BuildContext context) {
    String type = 'Shop', category = '';
    int? vehicleId;
    final amtCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    final state = context.read<AppState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(ctx).viewInsets.bottom),
                child: Container(
                  decoration: const BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20))),
                  padding: const EdgeInsets.all(20),
                  child: SingleChildScrollView(
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Add Expense',
                                    style: TextStyle(
                                        color: AppColors.text,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 18)),
                                IconButton(
                                    icon: const Icon(Icons.close,
                                        color: AppColors.textMuted),
                                    onPressed: () => Navigator.pop(ctx)),
                              ]),
                          const SizedBox(height: 12),
                          const Text('EXPENSE TYPE',
                              style: TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.8)),
                          const SizedBox(height: 8),
                          ToggleButtonRow(
                              options: const ['Shop', 'Vehicle'],
                              selected: type,
                              onChanged: (v) => setModalState(() => type = v)),
                          const SizedBox(height: 14),
                          AppDropdown(
                            label: 'Category',
                            value: AppConstants.expenseCategories
                                    .contains(category)
                                ? category
                                : null,
                            items:
                                AppConstants.expenseCategories.toSet().toList(),
                            onChanged: (v) {
                              setModalState(() {
                                category = v ?? '';
                              });
                            },
                            required: true,
                          ),
                          AppTextField(
                              label: 'Amount',
                              controller: amtCtrl,
                              keyboardType: TextInputType.number,
                              required: true),
                          AppDropdown(
                              label: 'Payment Mode',
                              value:
                                  AppConstants.paymentTypes.contains(category)
                                      ? category
                                      : null,
                              items: AppConstants.paymentTypes.toSet().toList(),
                              onChanged: (v) =>
                                  setModalState(() => category = v ?? ''),
                              required: true),
                          AppDropdown(
                              label: 'Voucher Type',
                              value: AppConstants.types.contains(category)
                                  ? category
                                  : null,
                              items: AppConstants.types.toSet().toList(),
                              onChanged: (v) =>
                                  setModalState(() => category = v ?? ''),
                              required: true),
                          if (type == 'Vehicle') ...[
                            const Text('VEHICLE',
                                style: TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.8)),
                            const SizedBox(height: 6),
                            DropdownButtonFormField<int>(
                              value: vehicleId,
                              decoration: const InputDecoration(
                                  hintText: 'Select vehicle...'),
                              dropdownColor: AppColors.cardLight,
                              style: const TextStyle(
                                  color: AppColors.text, fontSize: 14),
                              items: state.vehicles
                                  .map((v) => DropdownMenuItem(
                                      value: v.id,
                                      child: Text(
                                          '${v.brand} ${v.model} (${v.year})')))
                                  .toList(),
                              onChanged: (v) =>
                                  setModalState(() => vehicleId = v),
                            ),
                            const SizedBox(height: 14),
                          ],
                          AppTextField(
                              label: 'Note',
                              controller: noteCtrl,
                              hint: 'Optional note'),
                          const SizedBox(height: 8),
                          PrimaryButton(
                              label: 'Add Expense',
                              onPressed: () {
                                if (amtCtrl.text.isEmpty || category.isEmpty)
                                  return;
                                state.addExpense(Expense(
                                  id: DateTime.now().millisecondsSinceEpoch,
                                  category: category,
                                  amount: double.parse(amtCtrl.text),
                                  date: DateTime.now()
                                      .toString()
                                      .substring(0, 10),
                                  type: type,
                                  note: noteCtrl.text,
                                  vehicleId: vehicleId,
                                ));
                                Navigator.pop(ctx);
                              }),
                        ]),
                  ),
                ),
              )),
    );
  }
}

// ──────────────────────────────────────────────────────────────
// REPORTS SCREEN
// ──────────────────────────────────────────────────────────────
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  String _dateFrom = '', _dateTo = '';

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final sold = state.soldVehicles;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text('Reports'),
        leading: Builder(
            builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(ctx).openDrawer())),
        bottom: TabBar(
          controller: _tabCtrl,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textMuted,
          labelStyle:
              const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
          tabs: const [
            Tab(text: 'BUYING'),
            Tab(text: 'SELLING'),
            Tab(text: 'DAY BOOK'),
            Tab(text: 'PROFIT')
          ],
        ),
      ),
      drawer: AppDrawer(
          currentRoute: '/reports',
          onLogout: () => Navigator.pushReplacementNamed(context, '/login')),
      body: Column(
        children: [
          // Date filter + export
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.secondary,
            child: Column(children: [
              Row(children: [
                Expanded(
                    child: _dateField('From', _dateFrom,
                        (v) => setState(() => _dateFrom = v))),
                const SizedBox(width: 10),
                Expanded(
                    child: _dateField(
                        'To', _dateTo, (v) => setState(() => _dateTo = v))),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                Expanded(
                    child: ElevatedButton.icon(
                        icon: Icon(Icons.picture_as_pdf_rounded, size: 16),
                        label: Text('Export PDF'),
                        onPressed: () {})),
                SizedBox(width: 10),
                Expanded(
                    child: OutlinedButton.icon(
                  icon: Icon(Icons.table_chart_rounded, size: 16),
                  label: Text('Export CSV'),
                  style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.text,
                      side: BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 12)),
                  onPressed: () {},
                )),
              ]),
            ]),
          ),
          // Summary
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Expanded(
                  child: StatCard(
                      label: 'Total Bought',
                      value: '${state.vehicles.length}',
                      icon: Icons.shopping_cart_rounded,
                      color: AppColors.info,
                      sub: formatCurrencyFull(state.totalBuyCost))),
              SizedBox(width: 10),
              Expanded(
                  child: StatCard(
                      label: 'Total Sold',
                      value: '${sold.length}',
                      icon: Icons.sell_rounded,
                      color: AppColors.success,
                      sub: formatCurrencyFull(state.totalRevenue))),
            ]),
          ),
          Expanded(
              child: TabBarView(
            controller: _tabCtrl,
            children: [
              _BuyingReport(state: state),
              _SellingReport(state: state),
              _DayBook(state: state),
              _ProfitReport(state: state),
            ],
          )),
        ],
      ),
   
    );
  }

  Widget _dateField(String label, String val, ValueChanged<String> onChange) {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            builder: (_, child) => Theme(
                data: ThemeData.dark().copyWith(
                    colorScheme:
                        const ColorScheme.dark(primary: AppColors.primary)),
                child: child!));
        if (picked != null) onChange(picked.toString().substring(0, 10));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
            color: AppColors.cardLight,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border)),
        child: Row(children: [
          const Icon(Icons.calendar_today_rounded,
              color: AppColors.textMuted, size: 14),
          const SizedBox(width: 8),
          Text(val.isEmpty ? label : val,
              style: TextStyle(
                  color: val.isEmpty ? AppColors.textMuted : AppColors.text,
                  fontSize: 12)),
        ]),
      ),
    );
  }
}

class _BuyingReport extends StatelessWidget {
  final AppState state;
  const _BuyingReport({required this.state});
  @override
  Widget build(BuildContext context) => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: state.vehicles.length,
        itemBuilder: (_, i) {
          final v = state.vehicles[i];
          return AppCard(
              child: Row(children: [
            Icon(vehicleIcon(v.type), color: AppColors.primary, size: 24),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('${v.brand} ${v.model} (${v.year})',
                      style: const TextStyle(
                          color: AppColors.text, fontWeight: FontWeight.w700)),
                  Text('${v.addedDate} · ${v.ownerType} Owner · ${v.fuel}',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 12)),
                  Text(v.sellerName,
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 11)),
                ])),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(formatCurrencyFull(v.buyPrice),
                  style: const TextStyle(
                      color: AppColors.info, fontWeight: FontWeight.w800)),
              StatusBadge(
                  label: v.status,
                  color:
                      v.status == 'Sold' ? AppColors.info : AppColors.success),
            ]),
          ]));
        },
      );
}

class _SellingReport extends StatelessWidget {
  final AppState state;
  const _SellingReport({required this.state});
  @override
  Widget build(BuildContext context) {
    final sold = state.soldVehicles;
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: sold.length,
      itemBuilder: (_, i) {
        final v = sold[i];
        return AppCard(
            child: Row(children: [
          Icon(vehicleIcon(v.type), color: AppColors.success, size: 24),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('${v.brand} ${v.model} (${v.year})',
                    style: const TextStyle(
                        color: AppColors.text, fontWeight: FontWeight.w700)),
                Text('${v.soldDate ?? ''} · ${v.buyerName ?? ''}',
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 12)),
              ])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(formatCurrencyFull(v.sellPrice),
                style: const TextStyle(
                    color: AppColors.success, fontWeight: FontWeight.w800)),
            Text('Buy: ${formatCurrencyFull(v.buyPrice)}',
                style:
                    const TextStyle(color: AppColors.textMuted, fontSize: 11)),
            Text('+${formatCurrencyFull(v.profit)}',
                style: TextStyle(
                    color: v.profit >= 0 ? AppColors.success : AppColors.danger,
                    fontWeight: FontWeight.w700,
                    fontSize: 12)),
          ]),
        ]));
      },
    );
  }
}

class _DayBook extends StatelessWidget {
  final AppState state;
  const _DayBook({required this.state});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> entries = [
      ...state.vehicles.map((v) => {
            'date': v.addedDate,
            'type': 'Buy',
            'desc': '${v.brand} ${v.model}',
            'amount': -v.buyPrice
          }),
      ...state.soldVehicles.map((v) => {
            'date': v.soldDate ?? '',
            'type': 'Sell',
            'desc': '${v.brand} ${v.model}',
            'amount': v.sellPrice
          }),
      ...state.expenses.map((e) => {
            'date': e.date,
            'type': 'Exp',
            'desc': e.category,
            'amount': -e.amount
          }),
    ];
    entries
        .sort((a, b) => (b['date'] as String).compareTo(a['date'] as String));
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: entries.length,
      itemBuilder: (_, i) {
        final e = entries[i];
        final typeStr = e['type'] as String;
        final col = typeStr == 'Buy'
            ? AppColors.info
            : typeStr == 'Sell'
                ? AppColors.success
                : AppColors.warning;
        final amt = e['amount'] as double;
        return AppCard(
            child: Row(children: [
          StatusBadge(label: typeStr, color: col),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(e['desc'] as String,
                    style: const TextStyle(
                        color: AppColors.text,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
                Text(e['date'] as String,
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 11)),
              ])),
          Text('${amt >= 0 ? '+' : ''}${formatCurrencyFull(amt)}',
              style: TextStyle(
                  color: col, fontWeight: FontWeight.w800, fontSize: 14)),
        ]));
      },
    );
  }
}

class _ProfitReport extends StatelessWidget {
  final AppState state;
  const _ProfitReport({required this.state});
  @override
  Widget build(BuildContext context) {
    final sold = state.soldVehicles;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...sold.map((v) {
          final vehExp = state.expenses
              .where((e) => e.vehicleId == v.id)
              .fold(0.0, (s, e) => s + e.amount);
          final p = v.profit - vehExp;
          return AppCard(
              child: Row(children: [
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('${v.brand} ${v.model} (${v.year})',
                      style: const TextStyle(
                          color: AppColors.text, fontWeight: FontWeight.w700)),
                  Text(
                      'Buy: ${formatCurrencyFull(v.buyPrice)} | Sell: ${formatCurrencyFull(v.sellPrice)}',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 12)),
                  if (vehExp > 0)
                    Text('Vehicle Exp: -${formatCurrencyFull(vehExp)}',
                        style: const TextStyle(
                            color: AppColors.warning, fontSize: 11)),
                ])),
            Text('${p >= 0 ? '+' : ''}${formatCurrencyFull(p)}',
                style: TextStyle(
                    color: p >= 0 ? AppColors.success : AppColors.danger,
                    fontWeight: FontWeight.w800,
                    fontSize: 16)),
          ]));
        }),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.success.withOpacity(0.3))),
          child: Column(children: [
            const Text('Summary',
                style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w700,
                    fontSize: 15)),
            const SizedBox(height: 12),
            ...[
              ['Total Revenue', state.totalRevenue, AppColors.success],
              ['Total Buy Cost', state.totalBuyCost, AppColors.info],
              ['Total Expenses', state.totalExpenses, AppColors.danger],
              [
                // 'Net Profit',
                // state.netProfit,
                // state.netProfit >= 0 ? AppColors.success : AppColors.danger
              ],
            ].map((item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item[0] as String,
                            style: const TextStyle(
                                color: AppColors.textMuted, fontSize: 13)),
                        Text(formatCurrencyFull(item[1] as double),
                            style: TextStyle(
                                color: item[2] as Color,
                                fontWeight: FontWeight.w700,
                                fontSize: 14)),
                      ]),
                )),
          ]),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────────
// CUSTOMERS SCREEN
// ──────────────────────────────────────────────────────────────
class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});
  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  String _search = '';
  final _searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final filtered = state.customers
        .where((c) =>
            _search.isEmpty ||
            c.name.toLowerCase().contains(_search.toLowerCase()) ||
            c.mobile.contains(_search))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text('Customers'),
        leading: Builder(
            builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(ctx).openDrawer())),
        actions: [
          IconButton(
              icon: const Icon(Icons.add_rounded),
              onPressed: () => _showAddCustomer(context))
        ],
      ),
      drawer: AppDrawer(
          currentRoute: '/customers',
          onLogout: () => Navigator.pushReplacementNamed(context, '/login')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _search = v),
            style: const TextStyle(color: AppColors.text),
            decoration: InputDecoration(
              hintText: 'Search name or mobile...',
              prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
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
        Expanded(
            child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
          itemCount: filtered.length,
          itemBuilder: (_, i) {
            final c = filtered[i];
            return AppCard(
                child: Row(children: [
              CircleAvatar(
                  backgroundColor: AppColors.primary.withOpacity(0.2),
                  child: Text(c.name.substring(0, 1),
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800))),
              const SizedBox(width: 14),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(c.name,
                        style: const TextStyle(
                            color: AppColors.text,
                            fontWeight: FontWeight.w700)),
                    Text('📱 ${c.mobile}',
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 12)),
                    Text('📍 ${c.address}',
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 11)),
                  ])),
              StatusBadge(
                  label: c.type,
                  color:
                      c.type == 'Buyer' ? AppColors.success : AppColors.info),
            ]));
          },
        )),
      ]),
    );
  }

  void _showAddCustomer(BuildContext context) {
    final nameCtrl = TextEditingController();
    final mobileCtrl = TextEditingController();
    final addrCtrl = TextEditingController();
    String type = 'Buyer';
    final state = context.read<AppState>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(ctx).viewInsets.bottom),
                child: Container(
                  decoration: const BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20))),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Add Customer',
                                  style: TextStyle(
                                      color: AppColors.text,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18)),
                              IconButton(
                                  icon: const Icon(Icons.close,
                                      color: AppColors.textMuted),
                                  onPressed: () => Navigator.pop(ctx)),
                            ]),
                        AppTextField(
                            label: 'Name',
                            controller: nameCtrl,
                            required: true),
                        AppTextField(
                            label: 'Mobile',
                            controller: mobileCtrl,
                            keyboardType: TextInputType.phone,
                            required: true),
                        AppTextField(
                            label: 'Address',
                            controller: addrCtrl,
                            maxLines: 2),
                        const Text('CUSTOMER TYPE',
                            style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.8)),
                        const SizedBox(height: 8),
                        ToggleButtonRow(
                            options: const ['Buyer', 'Seller'],
                            selected: type,
                            onChanged: (v) => setModalState(() => type = v)),
                        const SizedBox(height: 16),
                        PrimaryButton(
                            label: 'Add Customer',
                            onPressed: () {
                              state.addCustomer(Customer(
                                  id: DateTime.now().millisecondsSinceEpoch,
                                  name: nameCtrl.text,
                                  mobile: mobileCtrl.text,
                                  address: addrCtrl.text,
                                  type: type,
                                  addedDate: DateTime.now()
                                      .toString()
                                      .substring(0, 10)));
                              Navigator.pop(ctx);
                            }),
                      ]),
                ),
              )),
    );
  }
}

// ──────────────────────────────────────────────────────────────
// EMPLOYEES SCREEN
// ──────────────────────────────────────────────────────────────
class EmployeesScreen extends StatelessWidget {
  const EmployeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text('Employees'),
        leading: Builder(
            builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(ctx).openDrawer())),
        actions: [
          IconButton(icon: const Icon(Icons.add_rounded), onPressed: () {})
        ],
      ),
      drawer: AppDrawer(
          currentRoute: '/employees',
          onLogout: () => Navigator.pushReplacementNamed(context, '/login')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: state.employees.length,
        itemBuilder: (_, i) {
          final e = state.employees[i];
          final isAdmin = e.role == 'Admin';
          return AppCard(
              child: Row(children: [
            Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                    color: (isAdmin ? AppColors.primary : AppColors.info)
                        .withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14)),
                child: Center(
                    child: Text(e.name.substring(0, 1),
                        style: TextStyle(
                            color: isAdmin ? AppColors.primary : AppColors.info,
                            fontWeight: FontWeight.w800,
                            fontSize: 20)))),
            const SizedBox(width: 14),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(e.name,
                      style: const TextStyle(
                          color: AppColors.text, fontWeight: FontWeight.w700)),
                  Text('📱 ${e.mobile}',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 12)),
                  Text('Salary: ${formatCurrencyFull(e.salary)}/mo',
                      style: const TextStyle(
                          color: AppColors.success,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ])),
            StatusBadge(
                label: e.role,
                color: isAdmin ? AppColors.primary : AppColors.info),
          ]));
        },
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
// SETTINGS SCREEN
// ──────────────────────────────────────────────────────────────
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _companyCtrl,
      _phoneCtrl,
      _emailCtrl,
      _gstCtrl,
      _addrCtrl;

  @override
  void initState() {
    super.initState();
    final u = context.read<AppState>().user;
    _companyCtrl = TextEditingController(text: u.company);
    _phoneCtrl = TextEditingController(text: u.mobile);
    _emailCtrl = TextEditingController(text: u.email);
    _gstCtrl = TextEditingController(text: u.gst);
    _addrCtrl = TextEditingController(text: u.address);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text('Settings'),
        leading: Builder(
            builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(ctx).openDrawer())),
      ),
      drawer: AppDrawer(
          currentRoute: '/settings',
          onLogout: () => Navigator.pushReplacementNamed(context, '/login')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FormSection(title: '🏢 Company Details', children: [
            AppTextField(label: 'Company Name', controller: _companyCtrl),
            AppTextField(
                label: 'Phone',
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone),
            AppTextField(
                label: 'Email',
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress),
            AppTextField(label: 'GST Number', controller: _gstCtrl),
            AppTextField(label: 'Address', controller: _addrCtrl, maxLines: 2),
            PrimaryButton(
                label: 'Save Company Details',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Company details saved!'),
                      backgroundColor: AppColors.success));
                }),
          ]),
          FormSection(title: '👤 Profile', children: [
            _profileRow('Name', state.user.name, Icons.person_rounded),
            _profileRow('Mobile', state.user.mobile, Icons.phone_rounded),
            _profileRow('Role', state.user.role, Icons.badge_rounded),
            const SizedBox(height: 4),
            PrimaryButton(label: 'Update Profile', onPressed: () {}),
          ]),
          FormSection(title: '🔐 Security', children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.lock_reset_rounded),
              label: const Text('Change Password'),
              style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  foregroundColor: AppColors.text,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              onPressed: () {},
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  backgroundColor: AppColors.danger,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/login'),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _profileRow(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
          color: AppColors.cardLight,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Icon(icon, color: AppColors.primary, size: 18),
        const SizedBox(width: 12),
        Text(label,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
        const Spacer(),
        Text(value,
            style: const TextStyle(
                color: AppColors.text,
                fontWeight: FontWeight.w600,
                fontSize: 13)),
      ]),
    );
  }
}
