// ignore_for_file: deprecated_member_use, prefer_typing_uninitialized_variables, unused_element, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/collection.model.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductDetailTitleDesign2 extends StatelessWidget {
  ProductDetailTitleDesign2({
    Key? key,
    required this.design,
    required controller,
  }) : _controller = controller,
       super(key: key);
  final design;
  final _controller;
  final themeController = Get.find<ThemeController>();
  final productSettingController = Get.find<ProductSettingController>();

  @override
  Widget build(BuildContext context) {
    final productSetting = productSettingController.productSetting.value;

    return Obx(
      () => Container(
        margin: const EdgeInsets.all(AppDimensions.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product name with floating actions
            // Stack(
            //   children: [
            Container(
              // width: double.infinity,
              // padding: const EdgeInsets.fromLTRB(0, 0, 80, 0),
              child: Text(
                _controller.product.value.name.toString(),
                style: TextStyle(
                  color: themeController.defaultStyle(
                    'color',
                    design['style']['color'],
                  ),
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  letterSpacing: -0.8,
                  height: 1.2,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Floating action buttons
            // Positioned(
            //   top: 0,
            //   right: 0,
            //   child: _buildFloatingActions(
            //     productDetailData,
            //     productDetaiCatalog,
            //   ),
            // ),
            //   ],
            // ),
            const SizedBox(height: 20),

            // Price cards row
            if (_controller.product.value.showPrice == true)
              _buildPriceCards(productSetting),

            // Minimum order chip
            if (_controller.product.value.type == "pack" ||
                _controller.product.value.type == "set") ...[
              const SizedBox(height: 16),
              _buildMinimumOrderChip(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingActions(
    dynamic productDetailData,
    List<dynamic> catalog,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Wishlist
          if (_controller.product.value.showWishlist == true)
            _buildCircleButton(
              icon: _controller.product.value.isWishlist == true
                  ? Icons.favorite
                  : Icons.favorite_outline,
              color: _controller.product.value.isWishlist == true
                  ? AppColors.error
                  : AppColors.textSecondary,
              onTap: () {
                _controller.addToWishList(
                  _controller.product.value.sId,
                  _controller.product.value,
                );
              },
            ),

          // Download
          if (productDetailData.showDownloadCatalog == true) ...[
            if (_controller.product.value.showWishlist == true)
              const SizedBox(width: 4),
            _buildCatalogCircleButton(catalog),
          ],
        ],
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 22),
        ),
      ),
    );
  }

  Widget _buildCatalogCircleButton(List<dynamic> catalog) {
    if (catalog.length == 1) {
      return _buildCircleButton(
        icon: Icons.file_download_outlined,
        color: AppColors.primary,
        onTap: () {
          var file = catalog.first;
          _controller.downloadCatalog(file.fileName, file.fileUrl);
        },
      );
    }

    return PopupMenuButton<String>(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: AppColors.cardBackground,
      elevation: 12,
      offset: const Offset(0, 8),
      onSelected: (selectedName) {
        var selectedItem = catalog.firstWhere(
          (item) => item.name == selectedName,
          orElse: () => CatalogFileVM(
            name: '',
            fileName: '',
            fileUrl: '',
            fileType: '',
            sId: '',
          ),
        );
        if (selectedItem.name.isNotEmpty) {
          _controller.selectedCatalog.value = selectedItem.name;
          _controller.downloadCatalog(
            selectedItem.fileName,
            selectedItem.fileUrl,
          );
        }
      },
      itemBuilder: (context) => catalog
          .map<PopupMenuItem<String>>(
            (item) => PopupMenuItem<String>(
              value: item.name,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  item.name,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          )
          .toList(),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.file_download_outlined,
          color: AppColors.primary,
          size: 22,
        ),
      ),
    );
  }

  Widget _buildPriceCards(dynamic productSetting) {
    final product = _controller.product.value;
    final currencySymbol = product.currencySymbol;
    final isPackOrSet = product.type == "pack" || product.type == "set";
    final perPiece = isPackOrSet ? " / Piece" : "";

    final hasDiscount =
        productSetting.priceDisplayType == 'mrp-and-selling-price' &&
        !isPackOrSet &&
        product.offer != null &&
        product.offer! > 0;

    return Row(
      children: [
        // Main price card
        Expanded(
          flex: hasDiscount ? 3 : 1,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Price',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  productSetting.priceDisplayType == 'mrp'
                      ? "MRP $currencySymbol${product.price!.mrp}$perPiece"
                      : "$currencySymbol${product.price!.sellingPrice}$perPiece",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Discount card
        if (hasDiscount) ...[
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.error, AppColors.error.withOpacity(0.7)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.error.withOpacity(0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.local_offer,
                        color: Colors.white.withOpacity(0.9),
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'You Save',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${product.offer}% OFF',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$currencySymbol${product.price!.mrp}',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      decoration: TextDecoration.lineThrough,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ] else if (product.offer != null && product.offer! > 0) ...[
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.error, AppColors.error.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.error.withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.local_offer, color: Colors.white, size: 20),
                const SizedBox(height: 4),
                Text(
                  '${product.offer}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                Text(
                  'OFF',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMinimumOrderChip() {
    final product = _controller.product.value;
    final moq = product.moq?.toString() ?? '';
    final unit = product.type == 'pack' && product.isCustomizable == true
        ? 'Pieces'
        : product.type == 'pack' && product.isCustomizable == false
        ? 'Pack'
        : product.type == 'set' && product.isCustomizable == false
        ? 'Set'
        : product.type == 'set' && product.isCustomizable == true
        ? 'Pieces'
        : '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: 18,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  const TextSpan(text: 'Minimum Order: '),
                  TextSpan(
                    text: '$moq $unit',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
