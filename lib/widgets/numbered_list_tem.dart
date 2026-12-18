import 'package:flutter/material.dart';
import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';

class AutoNumberedList extends StatelessWidget {
  final List<String> items;
  final Color badgeColor;
  final Color numberColor;
  final double borderRadius;
  final bool scrollable;

  const AutoNumberedList({
    super.key,
    required this.items,
    this.badgeColor = AppColors.textYellow,
    this.numberColor = AppColors.textBlack,
    this.borderRadius = 100, // Use 16.0 for a full circle
    this.scrollable = false, // Set true if used standalone instead of inside another scroll view
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: !scrollable,
      physics: scrollable
          ? const AlwaysScrollableScrollPhysics()
          : const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final number = index + 1; // Automatically gets 1, 2, 3...

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Auto-numbered badge with rounded border
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(borderRadius),
                  // border: Border.all(
                  //   color: numberColor.withValues(alpha: 0.5),
                  //   width: 1.5,
                  // ),
                ),
                child: Text(
                  '$number',
                  style: TextStyle(
                    color: numberColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    items[index],
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
