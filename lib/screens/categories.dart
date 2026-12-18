import 'package:grocessary_layout_practice/constants/app_strings.dart';
import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:grocessary_layout_practice/widgets/app_back_button.dart';
import 'package:grocessary_layout_practice/widgets/category_card.dart';
import 'package:grocessary_layout_practice/widgets/numbered_list_tem.dart';
import 'package:grocessary_layout_practice/widgets/promo_banner.dart';
import 'package:grocessary_layout_practice/widgets/section_title.dart';
import 'package:material_ui/material_ui.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.textWhite,
        elevation: 0,
        centerTitle: true,
        leading: const AppBackButton(),
        title: const SectionTitle(
          title: AppStrings.categories,
          style: AppTextStyles.screenTitle,
        ),
      ),
      // SingleChildScrollView prevents vertical overflow on smaller screens
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PromoBanner(
              heading: AppStrings.promoHeading,
              subText: AppStrings.promoSubText,
            ),
            const SizedBox(height: 16),
            const SectionTitle(
              title: AppStrings.categories,
              style: AppTextStyles.screenTitle,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: CategoryCard(
                    heading: 'Vegetables & Fruits',
                    subText: '20+ more ...',
                    containerColor: AppColors.primaryBlue,
                    backgroundColor: AppColors.lightBlue,
                    borderColor: AppColors.darkBlue,
                  ),
                ),
                Expanded(
                  child: CategoryCard(
                    heading: 'Vegetables & Fruits',
                    subText: '20+ more ...',
                    containerColor: AppColors.brightGreen,
                    backgroundColor: AppColors.lightBrightGreen,
                    borderColor: AppColors.mintGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: CategoryCard(
                    heading: 'Cooking & Elements',
                    subText: '10+ more ...',
                    containerColor: AppColors.skyBlue,
                    backgroundColor: AppColors.lightCyanBlue,
                    borderColor: AppColors.cyanBlue,
                  ),
                ),
                Expanded(
                  child: CategoryCard(
                    heading: 'Chicken & Beef',
                    subText: '2+ more ...',
                    containerColor: AppColors.warmOrange,
                    backgroundColor: AppColors.lightBrightYellow,
                    borderColor: AppColors.brightYellow,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: CategoryCard(
                    heading: 'Vegetables & Fruits',
                    subText: '20+ more ...',
                    containerColor: AppColors.coralRed,
                    backgroundColor: AppColors.lightTangerineOrange,
                    borderColor: AppColors.tangerineOrange,
                  ),
                ),
                Expanded(
                  child: CategoryCard(
                    heading: 'Transport & Vehicles',
                    subText: '20+ more ...',
                    containerColor: AppColors.electricPurple,
                    backgroundColor: AppColors.lightElectricPurple,
                    borderColor: AppColors.electricPurple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const SectionTitle(
              title: AppStrings.categories,
              style: AppTextStyles.screenTitle,
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.textLightGray,
                  width: 7.0,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    const SectionTitle(
                      title: AppStrings.categories,
                      style: AppTextStyles.largeTitle,
                    ),
                    const SizedBox(height: 16),
                    const AutoNumberedList(
                      items: [
                        'Vegetables are parts of plants that are consumed by humans..',
                        'Vegetables are parts of plants that are consumed by humans.',
                        'Vegetables are parts of plants that are consumed by humans..',
                        'Vegetables are parts of plants that are consumed by humans...',
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.overlayGray,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.divider,
                            width: 1.5,
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(
                                Icons.star,
                                color: AppColors.starAmber,
                                size: 30,
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.star,
                                color: AppColors.starAmber,
                                size: 30,
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.star,
                                color: AppColors.starAmber,
                                size: 30,
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.star,
                                color: AppColors.starAmber,
                                size: 30,
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.star,
                                color: AppColors.textPrimary,
                                size: 30,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
