// lib/widgets/common_widgets.dart
import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

// ─── Stat Card ─────────────────────────────────────────────
class StatCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  final String? sub;
  const StatCard({super.key, required this.label, required this.value,
    required this.icon, required this.color, this.sub});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w800)),
              if (sub != null) Text(sub!, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ]),
          ),
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20),
          ),
        ],
      ),
    );
  }
}

// ─── Section Title ──────────────────────────────────────────
class SectionTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const SectionTitle(this.title, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: AppColors.text, fontSize: 17, fontWeight: FontWeight.w800)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

// ─── App Card ──────────────────────────────────────────────
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? borderColor;
  const AppCard({super.key, required this.child, this.padding, this.onTap, this.borderColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor ?? AppColors.border),
        ),
        child: child,
      ),
    );
  }
}

// ─── Status Badge ──────────────────────────────────────────
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  const StatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
    );
  }
}

// ─── Form Section ──────────────────────────────────────────
class FormSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const FormSection({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: AppColors.text, fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }
}

// ─── Toggle Button Row ─────────────────────────────────────
class ToggleButtonRow extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;
  final Color? activeColor;
  const ToggleButtonRow({super.key, required this.options, required this.selected, required this.onChanged, this.activeColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: options.map((opt) {
        final isSelected = selected == opt;
        final ac = activeColor ?? AppColors.primary;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(opt),
            child: Container(
              margin: EdgeInsets.only(right: opt == options.last ? 0 : 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? ac : AppColors.cardLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(opt, style: TextStyle(color: isSelected ? Colors.white : AppColors.textMuted, fontWeight: FontWeight.w700, fontSize: 14)),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ─── App Dropdown ──────────────────────────────────────────
class AppDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool required;
  const AppDropdown({super.key, required this.label, required this.value, required this.items, required this.onChanged, this.required = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        RichText(text: TextSpan(
          text: label.toUpperCase(),
          style: const TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8),
          children: required ? [const TextSpan(text: ' *', style: TextStyle(color: AppColors.danger))] : [],
        )),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value?.isEmpty == true ? null : value,
          decoration: const InputDecoration(),
          dropdownColor: AppColors.cardLight,
          style: const TextStyle(color: AppColors.text, fontSize: 14),
          hint: Text('Select $label...', style: const TextStyle(color: AppColors.textMuted)),
          items: items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
          onChanged: onChanged,
        ),
      ]),
    );
  }
}

// ─── App Text Field ────────────────────────────────────────
class AppTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? hint;
  final bool required;
  final int? maxLines;
  const AppTextField({super.key, required this.label, required this.controller,
    this.keyboardType, this.hint, this.required = false, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        RichText(text: TextSpan(
          text: label.toUpperCase(),
          style: const TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8),
          children: required ? [const TextSpan(text: ' *', style: TextStyle(color: AppColors.danger))] : [],
        )),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(color: AppColors.text, fontSize: 14),
          decoration: InputDecoration(hintText: hint ?? 'Enter $label'),
        ),
      ]),
    );
  }
}

// ─── Primary Button ────────────────────────────────────────
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool fullWidth;
  final Color? color;
  final IconData? icon;
  const PrimaryButton({super.key, required this.label, required this.onPressed,
    this.fullWidth = true, this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: 52,
      child: ElevatedButton.icon(
        icon: icon != null ? Icon(icon, size: 18) : const SizedBox.shrink(),
        label: Text(label),
        style: ElevatedButton.styleFrom(backgroundColor: color ?? AppColors.primary),
        onPressed: onPressed,
      ),
    );
  }
}

// ─── Vehicle Icon ──────────────────────────────────────────
IconData vehicleIcon(String type) {
  switch (type) {
    case 'Two Wheeler': return Icons.two_wheeler;
    case 'Three Wheeler': return Icons.electric_rickshaw;
    case 'Commercial': return Icons.local_shipping;
    default: return Icons.directions_car;
  }
}

Color tyreColor(String stat) {
  switch (stat) {
    case 'Very Good': return AppColors.success;
    case 'Good': return AppColors.info;
    case 'Medium': return AppColors.warning;
    default: return AppColors.danger;
  }
}

String formatCurrency(double amount) {
  if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
  if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(1)}K';
  return '₹${amount.toStringAsFixed(0)}';
}

String formatCurrencyFull(double amount) {
  final str = amount.toStringAsFixed(0);
  final result = StringBuffer();
  int count = 0;
  for (int i = str.length - 1; i >= 0; i--) {
    if (count > 0 && (count == 3 || (count > 3 && (count - 3) % 2 == 0))) {
      result.write(',');
    }
    result.write(str[i]);
    count++;
  }
  return '₹${result.toString().split('').reversed.join('')}';
}
