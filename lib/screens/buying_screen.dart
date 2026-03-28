import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/app_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/common_widgets.dart';
// lib/screens/buying_screen.dart

class BuyingScreen extends StatefulWidget {
  const BuyingScreen({super.key});
  @override
  State<BuyingScreen> createState() => _BuyingScreenState();
}

class _BuyingScreenState extends State<BuyingScreen> {
  String _type = '',
      _brand = '',
      _fuel = '',
      _ownerType = '',
      _tyreStat = '',
      _rcType = '',
      _noc = 'Yes',
      _challan = 'No',
      _insurance = 'No';
  final _modelCtrl = TextEditingController();
  final _yearCtrl = TextEditingController(text: '${DateTime.now().year}');
  final _kmCtrl = TextEditingController();
  final _buyCtrl = TextEditingController();
  final _expSellCtrl = TextEditingController();
  final _challanAmtCtrl = TextEditingController();
  final _nocBankCtrl = TextEditingController();
  final _sellerNameCtrl = TextEditingController();
  final _sellerPhoneCtrl = TextEditingController();
  final _sellerAddrCtrl = TextEditingController();

  void _save() {
    final state = context.read<AppState>();
    final v = Vehicle(
      id: DateTime.now().millisecondsSinceEpoch,
      type: _type,
      brand: _brand,
      model: _modelCtrl.text,
      year: int.tryParse(_yearCtrl.text) ?? 2020,
      fuel: _fuel,
      km: double.tryParse(_kmCtrl.text) ?? 0,
      buyPrice: double.tryParse(_buyCtrl.text) ?? 0,
      sellPrice: double.tryParse(_expSellCtrl.text) ??
          (double.tryParse(_buyCtrl.text) ?? 0) * 1.1,
      ownerType: _ownerType,
      tyreStat: _tyreStat,
      rcType: _rcType,
      noc: _noc,
      insurance: _insurance,
      challan: _challan,
      challanAmt: double.tryParse(_challanAmtCtrl.text),
      nocBank: _nocBankCtrl.text,
      sellerName: _sellerNameCtrl.text,
      sellerPhone: _sellerPhoneCtrl.text,
      status: 'Available',
      addedDate: DateTime.now().toString().substring(0, 10),
    );
    state.addVehicle(v);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Vehicle added to inventory!'),
        backgroundColor: AppColors.success));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final buy = double.tryParse(_buyCtrl.text) ?? 0;
    final sell = double.tryParse(_expSellCtrl.text) ?? 0;
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
          title: const Text('Buy Vehicle'),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.pop(context))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        children: [
          FormSection(title: '👤 Seller Information', children: [
            AppTextField(
                label: 'Seller Name',
                controller: _sellerNameCtrl,
                hint: 'Full name',
                required: true),
            AppTextField(
                label: 'Seller Phone',
                controller: _sellerPhoneCtrl,
                keyboardType: TextInputType.phone,
                required: true),
            AppTextField(
                label: 'Seller Address',
                controller: _sellerAddrCtrl,
                hint: 'Full address',
                maxLines: 2),
          ]),
          FormSection(title: '🚗 Vehicle Details', children: [
            AppDropdown(
                label: 'Vehicle Type',
                value: _type,
                items: AppConstants.vehicleTypes,
                onChanged: (v) => setState(() => _type = v ?? ''),
                required: true),
            AppDropdown(
                label: 'Brand',
                value: _brand,
                items: AppConstants.vehicleBrands,
                onChanged: (v) => setState(() => _brand = v ?? ''),
                required: true),
            AppTextField(
                label: 'Model',
                controller: _modelCtrl,
                hint: 'e.g. Swift VXI',
                required: true),
            Row(children: [
              Expanded(
                  child: AppTextField(
                      label: 'Year',
                      controller: _yearCtrl,
                      keyboardType: TextInputType.number)),
              const SizedBox(width: 10),
              Expanded(
                  child: AppDropdown(
                      label: 'Fuel',
                      value: _fuel,
                      items: AppConstants.fuelTypes,
                      onChanged: (v) => setState(() => _fuel = v ?? ''))),
            ]),
            AppTextField(
                label: 'KM Driven',
                controller: _kmCtrl,
                keyboardType: TextInputType.number),
            AppDropdown(
                label: 'Owner Type',
                value: _ownerType,
                items: AppConstants.ownerTypes,
                onChanged: (v) => setState(() => _ownerType = v ?? ''),
                required: true),
            AppDropdown(
                label: 'Tyre Status',
                value: _tyreStat,
                items: AppConstants.tyreStatus,
                onChanged: (v) => setState(() => _tyreStat = v ?? '')),
          ]),
          FormSection(title: 'Pricing', children: [
            Row(children: [
              Expanded(
                  child: AppTextField(
                      label: 'Buy Price',
                      controller: _buyCtrl,
                      keyboardType: TextInputType.number,
                      required: true)),
              const SizedBox(width: 10),
              Expanded(
                  child: AppTextField(
                      label: 'Expected Sell',
                      controller: _expSellCtrl,
                      keyboardType: TextInputType.number)),
            ]),
            if (buy > 0 && sell > 0)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: AppColors.success.withOpacity(0.3))),
                child: Row(children: [
                  const Icon(Icons.trending_up_rounded,
                      color: AppColors.success, size: 18),
                  const SizedBox(width: 8),
                  Text('Expected Profit: ${formatCurrencyFull(sell - buy)}',
                      style: const TextStyle(
                          color: AppColors.success,
                          fontWeight: FontWeight.w700,
                          fontSize: 13)),
                ]),
              ),
          ]),
          FormSection(title: '📄 Documents', children: [
            const Text('CHALLAN',
                style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8)),
            const SizedBox(height: 8),
            ToggleButtonRow(
                options: const ['No', 'Yes'],
                selected: _challan,
                onChanged: (v) => setState(() => _challan = v),
                activeColor:
                    _challan == 'Yes' ? AppColors.danger : AppColors.success),
            if (_challan == 'Yes') ...[
              const SizedBox(height: 10),
              AppTextField(
                  label: 'Challan Amount',
                  controller: _challanAmtCtrl,
                  keyboardType: TextInputType.number)
            ],
            const SizedBox(height: 14),
            const Text('INSURANCE',
                style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8)),
            const SizedBox(height: 8),
            ToggleButtonRow(
                options: const ['No', 'Yes'],
                selected: _insurance,
                onChanged: (v) => setState(() => _insurance = v),
                activeColor: _insurance == 'Yes'
                    ? AppColors.success
                    : AppColors.cardLight),
            const SizedBox(height: 14),
            AppDropdown(
                label: 'RC Book Type',
                value: _rcType,
                items: AppConstants.rcTypes,
                onChanged: (v) => setState(() => _rcType = v ?? '')),
            const Text('NOC AVAILABLE',
                style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8)),
            const SizedBox(height: 8),
            ToggleButtonRow(
                options: const ['Yes', 'No'],
                selected: _noc,
                onChanged: (v) => setState(() => _noc = v),
                activeColor:
                    _noc == 'Yes' ? AppColors.success : AppColors.danger),
            if (_noc == 'No') ...[
              const SizedBox(height: 10),
              AppTextField(
                  label: 'Bank Name (Loan)',
                  controller: _nocBankCtrl,
                  hint: 'e.g. HDFC Bank')
            ],
          ]),
          PrimaryButton(
              label: 'Add to Inventory',
              onPressed: _save,
              icon: Icons.add_rounded),
        ],
      ),
    );
  }
}
