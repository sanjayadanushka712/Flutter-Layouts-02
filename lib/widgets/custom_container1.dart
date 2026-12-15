import 'package:material_ui/material_ui.dart';

class InfoCardContainer extends StatelessWidget {
  final String heading;
  final TextStyle headingStyle;
  final TextStyle subTextStyle;
  final String subText;
  final Color containerColor;
  final Color backgroundColor;

  const InfoCardContainer({
    super.key,
    required this.heading,
    required this.subText,
    required this.containerColor,
    required this.backgroundColor,
    required this.headingStyle,
    required this.subTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    // Outer container handles the screen/section background color if provided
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
            Text(heading, style: headingStyle),
            SizedBox(height: 8),
            Text(subText, style: subTextStyle),
            SizedBox(height: 8),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
