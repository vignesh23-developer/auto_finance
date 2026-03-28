import '../models/models.dart';
import '../utils/app_theme.dart';
import '../utils/app_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/common_widgets.dart';
// lib/screens/add_vehicle_screen.dart

class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({super.key});
  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  String _type = '',
      _brand = '',
      _model = '',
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
  final _sellCtrl = TextEditingController();
  final _challanAmtCtrl = TextEditingController();
  final _nocBankCtrl = TextEditingController();
  final _sellerNameCtrl = TextEditingController();
  final _sellerPhoneCtrl = TextEditingController();

  double get _profit {
    final buy = double.tryParse(_buyCtrl.text) ?? 0;
    final sell = double.tryParse(_sellCtrl.text) ?? 0;
    return sell - buy;
  }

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
      sellPrice: double.tryParse(_sellCtrl.text) ?? 0,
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
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Vehicle Buy successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Buy Vehicle'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          children: [
            // Photos
            FormSection(
              title: '📸 Vehicle Photos',
              children: [
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.6,
                  children: List.generate(
                    4,
                    (i) => GestureDetector(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.cardLight,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.border,
                            width: 2,
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.camera_alt_rounded,
                              color: AppColors.textMuted,
                              size: 28,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Photo ${i + 1}',
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Vehicle Details
            FormSection(
              title: '🚗 Vehicle Details',
              children: [
                AppDropdown(
                  label: 'Vehicle Type',
                  value: _type,
                  items: AppConstants.vehicleTypes,
                  onChanged: (v) => setState(() => _type = v ?? ''),
                  required: true,
                ),
                AppDropdown(
                  label: 'Brand',
                  value: _brand,
                  items: AppConstants.vehicleBrands,
                  onChanged: (v) => setState(() => _brand = v ?? ''),
                  required: true,
                ),
                AppTextField(
                  label: 'Model',
                  controller: _modelCtrl,
                  hint: 'e.g. Swift VXI',
                  required: true,
                ),
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: 'Year',
                        controller: _yearCtrl,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: AppDropdown(
                        label: 'Fuel Type',
                        value: _fuel,
                        items: AppConstants.fuelTypes,
                        onChanged: (v) => setState(() => _fuel = v ?? ''),
                      ),
                    ),
                  ],
                ),
                AppTextField(
                  label: 'KM Driven',
                  controller: _kmCtrl,
                  keyboardType: TextInputType.number,
                  hint: 'e.g. 45000',
                ),
                AppDropdown(
                  label: 'Owner Type',
                  value: _ownerType,
                  items: AppConstants.ownerTypes,
                  onChanged: (v) => setState(() => _ownerType = v ?? ''),
                  required: true,
                ),
                AppDropdown(
                  label: 'Tyre Status',
                  value: _tyreStat,
                  items: AppConstants.tyreStatus,
                  onChanged: (v) => setState(() => _tyreStat = v ?? ''),
                  required: true,
                ),
                AppTextField(
                  label: 'Vehicle Register Number',
                  controller: _kmCtrl,
                  keyboardType: TextInputType.number,
                  hint: 'e.g.5646545',
                ),
                AppTextField(
                  label: 'Vehicle Color',
                  controller: _kmCtrl,
                  keyboardType: TextInputType.number,
                  hint: 'e.g.Red',
                ),
              ],
            ),

            // Pricing
            FormSection(
              title: '💰 Pricing',
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: 'Buy Price',
                        controller: _buyCtrl,
                        keyboardType: TextInputType.number,
                        required: true,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: AppTextField(
                        label: 'Sell Price',
                        controller: _sellCtrl,
                        keyboardType: TextInputType.number,
                        required: true,
                      ),
                    ),
                  ],
                ),
                if (_buyCtrl.text.isNotEmpty && _sellCtrl.text.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.success.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.trending_up_rounded,
                          color: AppColors.success,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Expected Profit: ${formatCurrencyFull(_profit)}',
                          style: const TextStyle(
                            color: AppColors.success,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),

            // Documents
            FormSection(
              title: '📄 Documents',
              children: [
                // Challan
                const Text(
                  'CHALLAN',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                ToggleButtonRow(
                  options: const ['No', 'Yes'],
                  selected: _challan,
                  onChanged: (v) => setState(() => _challan = v),
                  activeColor:
                      _challan == 'Yes' ? AppColors.danger : AppColors.success,
                ),
                if (_challan == 'Yes') ...[
                  const SizedBox(height: 12),
                  AppTextField(
                    label: 'Challan Amount',
                    controller: _challanAmtCtrl,
                    keyboardType: TextInputType.number,
                  ),
                ],
                SizedBox(height: 14),

                // Insurance
                Text(
                  'INSURANCE LIVE',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                SizedBox(height: 8),
                ToggleButtonRow(
                  options: ['No', 'Yes'],
                  selected: _insurance,
                  onChanged: (v) => setState(() => _insurance = v),
                  activeColor: _insurance == 'Yes'
                      ? AppColors.success
                      : AppColors.cardLight,
                ),
                if (_insurance == 'Yes') ...[
                  SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardLight,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.border,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.upload_file_rounded,
                            color: AppColors.textMuted,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Upload Insurance Document',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 14),

                // RC Book
                AppDropdown(
                  label: 'RC Book Type',
                  value: _rcType,
                  items: AppConstants.rcTypes,
                  onChanged: (v) => setState(() => _rcType = v ?? ''),
                  required: true,
                ),

                // NOC
                const Text(
                  'NOC AVAILABLE',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                ToggleButtonRow(
                  options: const ['Yes', 'No'],
                  selected: _noc,
                  onChanged: (v) => setState(() => _noc = v),
                  activeColor:
                      _noc == 'Yes' ? AppColors.success : AppColors.danger,
                ),
                if (_noc == 'No') ...[
                  const SizedBox(height: 12),
                  AppTextField(
                    label: 'Bank Name (Loan)',
                    controller: _nocBankCtrl,
                    hint: 'e.g. HDFC Bank',
                  ),
                ],
              ],
            ),

            // Seller
            FormSection(
              title: '👤 Seller Details',
              children: [
                AppTextField(
                  label: 'Seller Name',
                  controller: _sellerNameCtrl,
                  hint: 'Full name',
                ),
                AppTextField(
                  label: 'Seller Phone',
                  controller: _sellerPhoneCtrl,
                  keyboardType: TextInputType.phone,
                  hint: '10-digit mobile',
                ),
                AppTextField(
                  label: 'Seller Address',
                  controller: _sellerPhoneCtrl,
                  keyboardType: TextInputType.phone,
                  hint: 'Seller Address',
                  maxLines: 4,
                ),
              ],
            ),

            PrimaryButton(
              label: 'Buy Vehicle',
              onPressed: _save,
              icon: Icons.add_rounded,
            ),
          ],
        ),
      ),
    );
  }
}
