import 'package:material_ui/material_ui.dart'; // Fixed standard Flutter import
import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';

class InfoCardContainer2 extends StatelessWidget {
  final String heading;
  final TextStyle headingStyle;
  final TextStyle subTextStyle;
  final String subText;
  final String price;
  final Color containerColor;
  final Color backgroundColor;
  final VoidCallback? onAddTap; // Optional tap callback for the plus button

  const InfoCardContainer2({
    super.key,
    required this.heading,
    required this.subText,
    required this.containerColor,
    required this.backgroundColor,
    required this.headingStyle,
    required this.subTextStyle,
    required this.price,
    this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(heading, style: headingStyle),
            const SizedBox(height: 8),
            Row(
              // Pushes price to the left corner and plus icon to the right corner
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(subText, style: subTextStyle),
                    const SizedBox(height: 8),
                    Text(price, style: AppTextStyles.headingYellow),
                  ],
                ),
                GestureDetector(
                  onTap: onAddTap,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        100,
                      ), // Rounded border
                      border: Border.all(
                        color: AppColors.textWhite, // Border color
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 30,
                      color: AppColors.textWhite,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
