import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Placeholder used until real product images are added.
class ProductImageCard extends StatelessWidget {
  final IconData icon;
  final double height;
  final double iconSize;
  final Color backgroundColor;
  final Color iconColor;

  const ProductImageCard({
    super.key,
    this.icon = Icons.shopping_cart,
    this.height = 200,
    this.iconSize = 150,
    this.backgroundColor = AppColors.lightYellow,
    this.iconColor = AppColors.productIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, size: iconSize, color: iconColor),
    );
  }
}
