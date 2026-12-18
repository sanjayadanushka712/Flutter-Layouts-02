import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:grocessary_layout_practice/widgets/section_title.dart';
import 'package:material_ui/material_ui.dart';

/// A titled paragraph of information, used by the product details screen.
class InfoSection extends StatelessWidget {
  final String title;
  final String body;

  const InfoSection({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: title),
        const SizedBox(height: 8),
        Text(body, style: AppTextStyles.bodyText),
      ],
    );
  }
}
