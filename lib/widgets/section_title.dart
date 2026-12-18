import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Reusable section heading shared by all three screens.
class SectionTitle extends StatelessWidget {
  final String title;
  final TextStyle style;

  const SectionTitle({
    super.key,
    required this.title,
    this.style = AppTextStyles.sectionTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(title, style: style);
  }
}
