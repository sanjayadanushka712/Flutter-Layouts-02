import 'package:grocessary_layout_practice/constants/app_strings.dart';
import 'package:grocessary_layout_practice/constants/theme/app_colors.dart';
import 'package:grocessary_layout_practice/constants/theme/app_fonts.dart';
import 'package:grocessary_layout_practice/widgets/app_back_button.dart';
import 'package:grocessary_layout_practice/widgets/gradient_button.dart';
import 'package:grocessary_layout_practice/widgets/info_section.dart';
import 'package:grocessary_layout_practice/widgets/price_list_item.dart';
import 'package:grocessary_layout_practice/widgets/product_image_card.dart';
import 'package:grocessary_layout_practice/widgets/promo_banner.dart';
import 'package:grocessary_layout_practice/widgets/section_title.dart';
import 'package:grocessary_layout_practice/widgets/total_row.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  void _showPaymentMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.paymentDemoMessage)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.textWhite,
        elevation: 0,
        centerTitle: true,
        leading: const AppBackButton(),
        title: const SectionTitle(
          title: AppStrings.productDetailsTitle,
          style: AppTextStyles.screenTitle,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PromoBanner(
              heading: AppStrings.promoHeading,
              subText: AppStrings.promoSubText,
            ),
            const SizedBox(height: 16),
            const ProductImageCard(),
            const SizedBox(height: 20),
            const InfoSection(
              title: AppStrings.productInformationTitle,
              body: AppStrings.vegetableDescription,
            ),
            const SizedBox(height: 20),
            const InfoSection(
              title: AppStrings.productInformationTitle,
              body: AppStrings.vegetableDescription,
            ),
            const SizedBox(height: 24),
            const SectionTitle(title: AppStrings.priceList),
            const SizedBox(height: 12),
            const PriceListItem(number: 1, name: 'Green peas', weight: '100g'),
            const PriceListItem(
              number: 2,
              name: 'Brussels sprouts.',
              weight: '100g',
            ),
            const PriceListItem(number: 3, name: 'Broccoli', weight: '100g'),
            const SizedBox(height: 16),
            const TotalRow(amount: '230\$'),
            const SizedBox(height: 24),
            GradientButton(
              label: AppStrings.proceedToPay,
              onPressed: () => _showPaymentMessage(context),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
