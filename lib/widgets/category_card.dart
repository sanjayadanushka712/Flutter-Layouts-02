import 'package:flutter/material.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';

class CategoryCard extends StatelessWidget {
  final String heading;
  final String subText;
  final Color containerColor;
  final Color backgroundColor;
  final Color borderColor;

  const CategoryCard({
    super.key,
    required this.heading,
    required this.subText,
    required this.containerColor,
    required this.backgroundColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: backgroundColor,
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    heading,
                    style: AppTextStyles.headingBlack.copyWith(fontSize: 14),
                    // Removed maxLines: 1 and overflow so text wraps to the next line naturally
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subText,
                    style: AppTextStyles.subtitleBlack.copyWith(fontSize: 11),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: containerColor,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
