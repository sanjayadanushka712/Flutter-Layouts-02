import 'package:grocessary_layout_practice/widgets/numbered_list_tem.dart';
import 'package:material_ui/material_ui.dart'; // <-- Make sure this is flutter/material.dart
import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:grocessary_layout_practice/screens/home.dart';
import 'package:grocessary_layout_practice/widgets/category_card.dart';
import 'package:grocessary_layout_practice/widgets/promo_banner.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.textWhite,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const Home()),
              (route) => false,
            );
          },
        ),
        title: Text(
          'Categories',
          style: AppTextStyles.headingBlack.copyWith(fontSize: 20),
        ),
      ),
      // SingleChildScrollView prevents vertical overflow on smaller screens
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PromoBanner(
              heading: "Get 100% off on Groceries Plus T&C Apply",
              subText: "Sped payments with master and visa",
            ),
            const SizedBox(height: 16),
            Text(
              'Categories',
              style: AppTextStyles.headingBlack.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                // Wrap each CategoryCard in Expanded so they share the Row width 50/50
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
                // Wrap each CategoryCard in Expanded so they share the Row width 50/50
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
                // Wrap each CategoryCard in Expanded so they share the Row width 50/50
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
                    containerColor: AppColors.magentaPurple,
                    backgroundColor: AppColors.lightElectricPurple,
                    borderColor: AppColors.electricPurple,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'Categories',
              style: AppTextStyles.headingBlack.copyWith(fontSize: 20),
            ),
            SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                // color: AppColors.strokeGray,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.textLightGray, // Stroke color
                  width: 7.0, // Stroke thickness
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16),
                    Text(
                      'Categories',
                      style: AppTextStyles.headingBlack.copyWith(fontSize: 24),
                    ),
                    SizedBox(height: 16),
                    AutoNumberedList(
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
                          color: const Color(
                            0x4FCACACA,
                          ), // Optional subtle background
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1.5,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: const [
                              Icon(Icons.star, color: Colors.amber, size: 30),
                              SizedBox(width: 2),
                              Icon(Icons.star, color: Colors.amber, size: 30),
                              SizedBox(width: 2),
                              Icon(Icons.star, color: Colors.amber, size: 30),
                              SizedBox(width: 2),
                              Icon(Icons.star, color: Colors.amber, size: 30),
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
