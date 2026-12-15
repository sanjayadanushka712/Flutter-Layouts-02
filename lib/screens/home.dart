import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:grocessary_layout_practice/widgets/custom_container1.dart';
import 'package:grocessary_layout_practice/widgets/custom_container2.dart';
import 'package:material_ui/material_ui.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.textWhite,
        elevation: 0,
        titleSpacing: 8, // Keeps the title close to the leading icon
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.bgPurple,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.location_on_rounded,
              color: AppColors.textWhite,
              size: 22,
            ),
          ),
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
            padding: const EdgeInsets.only(right: 12.0),
            child: InkWell(
              onTap: () {
                // Handle gift/rewards tap
              },
              customBorder: const CircleBorder(),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: AppColors.textLightOrange,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: AppColors.textWhite,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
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
                fillColor: AppColors.textgrayWhite, // Or AppColors.cardSurface
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide:
                      BorderSide.none, // Hides default underline/outline
                ),
              ),
            ),
            SizedBox(height: 16),
            Text("Explore Categories", style: AppTextStyles.headingBlack),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Vegetables',
                    subText: 'Vegetables are parts of plants that are consumed by humans...',
                    headingStyle: AppTextStyles.headingWhite,
                    subTextStyle: AppTextStyles.subtitleWhite,
                    containerColor: AppColors.textGreen,
                    backgroundColor: AppColors.bgPurple, // Container fill color
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Fish & Meat',
                    subText: 'Fish is the flesh of an animal used for food, and by that definition...',
                    headingStyle: AppTextStyles.headingWhite,
                    subTextStyle: AppTextStyles.subtitleWhite,
                    containerColor: AppColors.textGreen,
                    backgroundColor: AppColors.bgPurple, // Container fill color
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Vegetables',
                    subText: 'Vegetables are parts of plants that are consumed by humans...',
                    headingStyle: AppTextStyles.headingBlack,
                    subTextStyle: AppTextStyles.subtitleBlack,
                    containerColor: AppColors.textYellow,
                    backgroundColor:
                        AppColors.textOrange, // Container fill color
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: InfoCardContainer(
                    heading: 'Fish & Meat',
                    subText: 'Fish is the flesh of an animal used for food, and by that definition...',
                    headingStyle: AppTextStyles.headingBlack,
                    subTextStyle: AppTextStyles.subtitleBlack,
                    containerColor: AppColors.textYellow,
                    backgroundColor:
                        AppColors.textOrange, // Container fill color
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text("For Sale and Low Cost", style: AppTextStyles.headingBlack),
            SizedBox(height: 16),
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
                    backgroundColor: AppColors.bgPurple, // Container fill color
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: InfoCardContainer2(
                    heading: 'Coffee and Tea',
                    subText: '100 g',
                    price: '30\$',
                    headingStyle: AppTextStyles.headingWhite,
                    subTextStyle: AppTextStyles.subtitleWhite,
                    containerColor: AppColors.textGreen,
                    backgroundColor: AppColors.bgPurple, // Container fill color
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
