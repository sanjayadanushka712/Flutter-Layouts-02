import 'package:grocessary_layout_practice/constants/app_strings.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Reusable "Total / amount" summary row.
class TotalRow extends StatelessWidget {
  final String label;
  final String amount;

  const TotalRow({
    super.key,
    this.label = AppStrings.total,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(label, style: AppTextStyles.totalLabel),
        const SizedBox(width: 60),
        Text(amount, style: AppTextStyles.totalAmount),
      ],
    );
  }
}
