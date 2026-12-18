import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Gradient call-to-action button shared by screens that need a primary action.
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double width;
  final double height;

  const GradientButton({
    super.key,
    required this.label,
    this.onPressed,
    this.width = 280,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.payGradientStart, AppColors.payGradientEnd],
          ),
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(label, style: AppTextStyles.buttonLabel),
        ),
      ),
    );
  }
}
