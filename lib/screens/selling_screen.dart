import '../models/models.dart';
import 'dashboard_screen.dart';
import '../utils/app_theme.dart';
import '../utils/app_state.dart';
import '../widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/common_widgets.dart';
// lib/screens/selling_screen.dart

class SellingScreen extends StatefulWidget {
  const SellingScreen({super.key});
  @override
  State<SellingScreen> createState() => _SellingScreenState();
}

class _SellingScreenState extends State<SellingScreen> {
  int _step = 1;
  Vehicle? _selectedVehicle;
  final _buyerNameCtrl = TextEditingController();
  final _buyerPhoneCtrl = TextEditingController();
  final _sellPriceCtrl = TextEditingController();
  final _advanceCtrl = TextEditingController();
  String _payType = 'Cash', _payStatus = 'Paid';
  bool _saleComplete = false;
  Map<String, dynamic>? _receiptData;

  @override
  Widget build(BuildContext context) {
    final preselected = ModalRoute.of(context)?.settings.arguments as Vehicle?;
    if (preselected != null && _selectedVehicle == null && _step == 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          _selectedVehicle = preselected;
          _sellPriceCtrl.text = preselected.sellPrice.toStringAsFixed(0);
          _step = 2;
        });
      });
    }

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: _saleComplete
          ? null
          : AppBar(
              title: const Text('Sell Vehicle'),
              leading: Builder(
                builder: (ctx) => IconButton(
                  icon: _step == 1
                      ? const Icon(Icons.menu_rounded)
                      : const Icon(Icons.arrow_back_rounded),
                  onPressed: _step == 1
                      ? () => Scaffold.of(ctx).openDrawer()
                      : () => setState(() => _step--),
                ),
              ),
            ),
      drawer: AppDrawer(
        currentRoute: '/selling',
        onLogout: () => Navigator.pushReplacementNamed(context, '/login'),
      ),
      body: _saleComplete ? _buildReceipt() : _buildStepFlow(),

    );
  }

  Widget _buildStepFlow() {
    final state = context.watch<AppState>();
    return Column(
      children: [
        // Step indicator
        Container(
          color: AppColors.secondary,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Row(
            children: List.generate(3, (i) {
              final active = i + 1 == _step;
              final done = i + 1 < _step;
              return Expanded(
                child: Row(
                  children: [
                    Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: done
                                ? AppColors.success
                                : active
                                ? AppColors.primary
                                : AppColors.cardLight,
                          ),
                          child: Center(
                            child: done
                                ? const Icon(
                                    Icons.check_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  )
                                : Text(
                                    '${i + 1}',
                                    style: TextStyle(
                                      color: active
                                          ? Colors.white
                                          : AppColors.textMuted,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ['Select', 'Buyer', 'Payment'][i],
                          style: TextStyle(
                            color: active
                                ? AppColors.text
                                : AppColors.textMuted,
                            fontSize: 10,
                            fontWeight: active
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    if (i < 2)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.only(bottom: 18),
                          color: done ? AppColors.success : AppColors.border,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            children: [
              if (_step == 1) _buildStep1(context.watch<AppState>()),
              if (_step == 2) _buildStep2(),
              if (_step == 3) _buildStep3(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep1(AppState state) {
    final avail = state.availableVehicles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select vehicle to sell (${avail.length} available)',
          style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
        const SizedBox(height: 12),
        ...avail.map(
          (v) => AppCard(
            onTap: () => setState(() {
              _selectedVehicle = v;
              _sellPriceCtrl.text = v.sellPrice.toStringAsFixed(0);
              _step = 2;
            }),
            borderColor: _selectedVehicle?.id == v.id
                ? AppColors.primary
                : AppColors.border,
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    vehicleIcon(v.type),
                    color: AppColors.primary,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${v.brand} ${v.model}',
                        style: const TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '${v.year} · ${v.ownerType} Owner · ${v.fuel}',
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  formatCurrencyFull(v.sellPrice),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    if (_selectedVehicle == null) return const SizedBox();
    final v = _selectedVehicle!;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Icon(vehicleIcon(v.type), color: AppColors.primary, size: 28),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${v.brand} ${v.model} (${v.year})',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${v.fuel} · ${v.ownerType} Owner',
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        AppTextField(
          label: 'Buyer Name',
          controller: _buyerNameCtrl,
          hint: 'Full name',
          required: true,
        ),
        AppTextField(
          label: 'Buyer Phone',
          controller: _buyerPhoneCtrl,
          keyboardType: TextInputType.phone,
          hint: '10-digit mobile',
          required: true,
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: 'Next →',
          icon: Icons.arrow_forward_rounded,
          onPressed: () {
            if (_buyerNameCtrl.text.isNotEmpty &&
                _buyerPhoneCtrl.text.isNotEmpty)
              setState(() => _step = 3);
          },
        ),
      ],
    );
  }

  Widget _buildStep3() {
    final v = _selectedVehicle!;
    final sell = double.tryParse(_sellPriceCtrl.text) ?? 0;
    final buy = v.buyPrice;
    final profit = sell - buy;

    return Column(
      children: [
        AppTextField(
          label: 'Selling Price',
          controller: _sellPriceCtrl,
          keyboardType: TextInputType.number,
          required: true,
        ),
        AppTextField(
          label: 'Advance Amount',
          controller: _advanceCtrl,
          keyboardType: TextInputType.number,
          hint: '0',
        ),

        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'PAYMENT MODE',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: AppConstants.paymentTypes
              .map(
                (pt) => GestureDetector(
                  onTap: () => setState(() => _payType = pt),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: _payType == pt
                          ? AppColors.primary
                          : AppColors.card,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _payType == pt
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      pt,
                      style: TextStyle(
                        color: _payType == pt
                            ? Colors.white
                            : AppColors.textMuted,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),

        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'PAYMENT STATUS',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Row(
          children: [
            ...['Paid', 'Partial', 'Pending'].map((s) {
              final col = s == 'Paid'
                  ? AppColors.success
                  : s == 'Partial'
                  ? AppColors.warning
                  : AppColors.danger;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _payStatus = s),
                  child: Container(
                    margin: EdgeInsets.only(right: s == 'Pending' ? 0 : 8),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: _payStatus == s ? col : AppColors.card,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        s,
                        style: TextStyle(
                          color: _payStatus == s
                              ? Colors.white
                              : AppColors.textMuted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
        const SizedBox(height: 16),

        // Profit summary
        if (sell > 0)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.success.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                _summaryRow('Sell Price', formatCurrencyFull(sell)),
                _summaryRow('Buy Price', formatCurrencyFull(buy)),
                const Divider(color: AppColors.border, height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Gross Profit',
                      style: TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      formatCurrencyFull(profit),
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: 'Complete Sale & Generate Receipt',
          icon: Icons.receipt_long_rounded,
          onPressed: _completeSale,
        ),
      ],
    );
  }

  Widget _summaryRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    ),
  );

  void _completeSale() {
    if (_selectedVehicle == null || _sellPriceCtrl.text.isEmpty) return;
    final state = context.read<AppState>();
    final soldDate = DateTime.now().toString().substring(0, 10);
    state.sellVehicle(
      _selectedVehicle!.id,
      _buyerNameCtrl.text,
      _buyerPhoneCtrl.text,
      double.parse(_sellPriceCtrl.text),
      _payType,
      _payStatus,
      soldDate,
    );
    setState(() {
      _saleComplete = true;
      _receiptData = {
        'vehicle': _selectedVehicle,
        'buyerName': _buyerNameCtrl.text,
        'buyerPhone': _buyerPhoneCtrl.text,
        'sellPrice': double.parse(_sellPriceCtrl.text),
        'advance': double.tryParse(_advanceCtrl.text) ?? 0,
        'payType': _payType,
        'payStatus': _payStatus,
        'soldDate': soldDate,
      };
    });
  }

  Widget _buildReceipt() {
    final d = _receiptData!;
    final v = d['vehicle'] as Vehicle;
    final sell = d['sellPrice'] as double;
    final advance = d['advance'] as double;
    final profit = sell - v.buyPrice;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: 50,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Sale Successful! 🎉',
              style: TextStyle(
                color: AppColors.text,
                fontWeight: FontWeight.w900,
                fontSize: 24,
              ),
            ),
            const Text(
              'Receipt generated below',
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.primaryDark],
                      ),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'RAJ AUTO CONSULTANCY',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            letterSpacing: 1,
                          ),
                        ),
                        const Text(
                          'Sale Receipt',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        Text(
                          'Date: ${d['soldDate']}',
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        ...[
                          ['Vehicle', '${v.brand} ${v.model} (${v.year})'],
                          ['Fuel Type', v.fuel],
                          ['KM Driven', '${v.km.toStringAsFixed(0)} km'],
                          ['Owner Type', '${v.ownerType} Owner'],
                          ['Buyer Name', d['buyerName']],
                          ['Buyer Phone', d['buyerPhone']],
                          ['Payment Mode', d['payType']],
                          ['Sale Amount', formatCurrencyFull(sell)],
                          ['Advance Paid', formatCurrencyFull(advance)],
                          ['Balance Due', formatCurrencyFull(sell - advance)],
                        ].map(
                          (item) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item[0],
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 13,
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    item[1],
                                    style: const TextStyle(
                                      color: AppColors.text,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                    textAlign: TextAlign.right,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Divider(color: AppColors.border, height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.success.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.success.withOpacity(0.3),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Profit on this sale: ${formatCurrencyFull(profit)}',
                              style: const TextStyle(
                                color: AppColors.success,
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.share_rounded, size: 18),
                    label: const Text('Share'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.text,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
                    label: const Text('Export PDF'),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.text,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => Navigator.pushReplacementNamed(context, '/'),
                child: const Text('Back to Dashboard'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
