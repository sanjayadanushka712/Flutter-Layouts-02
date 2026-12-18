import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Standard back arrow used in the secondary screens.
class AppBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const AppBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      icon: const Icon(Icons.arrow_back_ios, color: AppColors.textBlack),
      onPressed: onPressed ?? () => Navigator.of(context).pop(),
    );
  }
}
