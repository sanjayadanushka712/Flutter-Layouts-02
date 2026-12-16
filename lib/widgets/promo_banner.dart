import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';

class PromoBanner extends StatelessWidget {
  final String heading;
  final String subText;

  const PromoBanner({super.key, required this.heading, required this.subText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        // 1. Expand to full available width (respecting the 8.0 outer padding)
        width: double.infinity,
        padding: const EdgeInsets.all(
          16.0,
        ), // Inner spacing so text doesn't touch the border
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColors.lightYellow,
          // 2. Add a yellow border
          border: Border.all(
            color:
                AppColors.textOrange, // Or use a custom yellow from AppColors
            width: 1.5, // Border thickness
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize
              .min, // Prevents the banner from stretching vertically
          children: [
            Text(
              heading,
              style: AppTextStyles.headingyellow.copyWith(
                color: AppColors.textOrange,
              ),
            ),
            const SizedBox(height: 8),
            Text(subText, style: AppTextStyles.subtitleBlack),
          ],
        ),
      ),
    );
  }
}
