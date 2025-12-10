// ignore_for_file: invalid_use_of_protected_member
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/order_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_add_to_cart_button.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_add_to_catalog_dwnld_button.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_description.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_image.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_related_products.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_rich_text.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_title.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_variant.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_enquiry_button.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_image_banner.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_image_downlad_button.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductDetailBlocks extends StatelessWidget {
  ProductDetailBlocks({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final _controller;
  final themeController = Get.find<ThemeController>();
  final _orderSettingController = Get.find<OrderSettingController>();

  @override
  Widget build(BuildContext context) {
    final blocks = _controller.template.value['layout']['blocks'];
    final footer = _controller.template.value['layout'] != null
        ? _controller.template.value['layout']['footer']
        : null;
    final buttonDesigns = ['design1', 'design4'];

    return Container(
      color: AppColors.softCream,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Obx(
          () => _controller.isLoading.value
              ? const SizedBox(
                  height: 400,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.premiumGold,
                      strokeWidth: 3,
                    ),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product detail blocks with premium styling
                    for (var i = 0; i < blocks.length; i++)
                      buildProductBlock(blocks, i),

                    // Bottom spacing for footer
                    if (footer != null && footer.isNotEmpty)
                      if ((themeController.bottomBarType.value == 'design1' &&
                              footer['componentId'] == 'footer-navigation') ||
                          (footer['componentId'] == 'add-to-cart-bar' &&
                              buttonDesigns.contains(footer['instanceId'])))
                        const SizedBox(height: 100),
                  ],
                ),
        ),
      ),
    );
  }

  Widget buildProductBlock(blocks, int index) {
    final design = blocks[index];
    final componentId = design['componentId'];
    final isVisible = design['visibility']['hide'] == false;

    if (!isVisible) return const SizedBox.shrink();

    switch (componentId) {
      case 'product-image':
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.paddingSmall),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 40,
                offset: const Offset(0, 8),
                spreadRadius: 0,
              ),
            ],
          ),
          child: ProductDetailImage(controller: _controller, design: design),
        );

      case 'product-title':
        return ProductDetailTitle(controller: _controller, design: design);

      case 'varaint-selector':
        return ProductDetailVariant(controller: _controller, design: design);

      case 'product-description':
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingLarge,
            vertical: AppDimensions.paddingSmall,
          ),
          child: _buildPremiumCard(
            child: ProductDetailDescription(
              controller: _controller,
              design: design,
            ),
            icon: Icons.description_outlined,
            title: 'DESCRIPTION',
          ),
        );

      case 'rich-text-block':
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingLarge,
            vertical: AppDimensions.paddingSmall,
          ),
          child: _buildPremiumCard(
            child: ProdcutDetailRichText(design: design),
            icon: Icons.info_outline,
            title: 'DETAILS',
          ),
        );

      case 'add-to-cart-button':
        return ProductAddToCartButton(controller: _controller, design: design);

      case 'catalog-download-block':
        return ProductAddToCatalogButton(
          controller: _controller,
          design: design,
        );

      case 'image-download-block':
        return ProductImageDownloadButton(
          controller: _controller,
          design: design,
        );

      case 'enquiry-button':
        if (_orderSettingController.orderSetting.value.orderType == 'enquiry') {
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingLarge,
              vertical: AppDimensions.padding,
            ),
            child: ProductEnquiryButton(
              controller: _controller,
              design: design,
            ),
          );
        }
        break;

      case 'image-banner-block':
        return Container(
          margin: const EdgeInsets.symmetric(
            vertical: AppDimensions.paddingSmall,
            horizontal: AppDimensions.paddingLarge,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              AppDimensions.borderRadiusLarge,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(
              AppDimensions.borderRadiusLarge,
            ),
            child: ProductImageBanner(design: design),
          ),
        );

      case 'related-products':
        if (_controller.relatedProduct.value.isNotEmpty ||
            _controller.relatedProducts.value.isNotEmpty) {
          final products = _controller.relatedProduct.value.isNotEmpty
              ? _controller.relatedProduct.value
              : _controller.relatedProducts.value;
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingLarge,
              vertical: AppDimensions.padding,
            ),
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                AppDimensions.borderRadiusLarge,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: AppColors.goldAccent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.recommend_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.padding),
                    const Text(
                      'YOU MAY ALSO LIKE',
                      style: AppTextStyles.premiumSectionTitle,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingLarge),
                ProductDetailRelatedProducts(
                  controller: _controller,
                  design: design,
                  products: products,
                ),
              ],
            ),
          );
        }
        break;

      case 'recently-viewed-products':
        if (_controller.recentlyView.value.isNotEmpty) {
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingLarge,
              vertical: AppDimensions.padding,
            ),
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                AppDimensions.borderRadiusLarge,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.elegantGray,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.history_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.padding),
                    const Text(
                      'RECENTLY VIEWED',
                      style: AppTextStyles.premiumSectionTitle,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingLarge),
                ProductDetailRelatedProducts(
                  controller: _controller,
                  design: design,
                  products: _controller.recentlyView.value,
                ),
              ],
            ),
          );
        }
        break;
    }

    return const SizedBox.shrink();
  }

  Widget _buildPremiumCard({
    required Widget child,
    required IconData icon,
    required String title,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Premium header with gradient accent
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.divider, width: 0.5),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: AppColors.premiumGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: AppColors.premiumGold, size: 20),
                ),
                const SizedBox(width: AppDimensions.padding),
                Text(title, style: AppTextStyles.premiumSectionTitle),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            child: child,
          ),
        ],
      ),
    );
  }
}
