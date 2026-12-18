import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:grocessary_layout_practice/screens/categories.dart';
import 'package:grocessary_layout_practice/screens/product_details.dart';
import 'package:grocessary_layout_practice/widgets/circle_icon_button.dart';
import 'package:grocessary_layout_practice/widgets/custom_container1.dart';
import 'package:grocessary_layout_practice/widgets/custom_container2.dart';
import 'package:grocessary_layout_practice/widgets/section_title.dart';
import 'package:material_ui/material_ui.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.textWhite,
        elevation: 0,
        titleSpacing: 8, // Keeps the title close to the leading icon
        leading: CircleIconButton(
          icon: Icons.location_on_rounded,
          backgroundColor: AppColors.bgPurple,
          iconColor: AppColors.textWhite,
          padding: const EdgeInsets.all(8),
          tooltip: 'Product details',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProductDetails()),
            );
          },
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Delivery Address', style: AppTextStyles.headingGray),
            Text('92 High Street, London', style: AppTextStyles.headingBlack),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleIconButton(
              icon: Icons.shopping_bag_outlined,
              backgroundColor: AppColors.textLightOrange,
              iconColor: AppColors.textWhite,
              padding: const EdgeInsets.all(10),
              tooltip: 'Categories',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Categories()),
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (value) {
                // Filter your list or trigger search here
              },
              decoration: InputDecoration(
                hintText: 'Search here',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.textgrayWhite,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const SectionTitle(
              title: 'Explore Categories',
              style: AppTextStyles.headingBlack,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Vegetables',
                    subText:
                        'Vegetables are parts of plants that are consumed by humans...',
                    headingStyle: AppTextStyles.headingWhite,
                    subTextStyle: AppTextStyles.subtitleWhite,
                    containerColor: AppColors.textGreen,
                    backgroundColor: AppColors.bgPurple,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Fish & Meat',
                    subText:
                        'Fish is the flesh of an animal used for food, and by that definition...',
                    headingStyle: AppTextStyles.headingWhite,
                    subTextStyle: AppTextStyles.subtitleWhite,
                    containerColor: AppColors.textGreen,
                    backgroundColor: AppColors.bgPurple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Vegetables',
                    subText:
                        'Vegetables are parts of plants that are consumed by humans...',
                    headingStyle: AppTextStyles.headingBlack,
                    subTextStyle: AppTextStyles.subtitleBlack,
                    containerColor: AppColors.textYellow,
                    backgroundColor: AppColors.textOrange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Fish & Meat',
                    subText:
                        'Fish is the flesh of an animal used for food, and by that definition...',
                    headingStyle: AppTextStyles.headingBlack,
                    subTextStyle: AppTextStyles.subtitleBlack,
                    containerColor: AppColors.textYellow,
                    backgroundColor: AppColors.textOrange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const SectionTitle(
              title: 'For Sale and Low Cost',
              style: AppTextStyles.headingBlack,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: InfoCardContainer2(
                    heading: 'Washing Liquid',
                    subText: '220 ml',
                    price: '230\$',
                    headingStyle: AppTextStyles.headingWhite,
                    subTextStyle: AppTextStyles.subtitleWhite,
                    containerColor: AppColors.textGreen,
                    backgroundColor: AppColors.bgPurple,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: InfoCardContainer2(
                    heading: 'Coffee and Tea',
                    subText: '100 g',
                    price: '30\$',
                    headingStyle: AppTextStyles.headingWhite,
                    subTextStyle: AppTextStyles.subtitleWhite,
                    containerColor: AppColors.textGreen,
                    backgroundColor: AppColors.bgPurple,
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
