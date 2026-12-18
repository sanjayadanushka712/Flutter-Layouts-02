import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// One row of the price list: number badge, item name, weight and
/// add/remove controls. Extracted from the product details screen.
class PriceListItem extends StatelessWidget {
  final int number;
  final String name;
  final String weight;
  final VoidCallback? onAdd;
  final VoidCallback? onRemove;

  const PriceListItem({
    super.key,
    required this.number,
    required this.name,
    required this.weight,
    this.onAdd,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.badgeYellow,
                  shape: BoxShape.circle,
                ),
                child: Text('$number', style: AppTextStyles.badgeNumber),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(name, style: AppTextStyles.priceItemName)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceGray,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(weight, style: AppTextStyles.weightText),
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: onAdd,
                      borderRadius: BorderRadius.circular(12),
                      child: const Icon(
                        Icons.add_circle_outline,
                        size: 18,
                        color: AppColors.textBlack54,
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: onRemove,
                      borderRadius: BorderRadius.circular(12),
                      child: const Icon(
                        Icons.remove_circle_outline,
                        size: 18,
                        color: AppColors.textBlack54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: AppColors.divider),
      ],
    );
  }
}
