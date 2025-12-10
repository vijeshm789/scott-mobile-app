// ignore_for_file: unused_local_variable, unnecessary_null_comparison, invalid_use_of_protected_member, deprecated_member_use, must_be_immutable, unused_element, prefer_typing_uninitialized_variables, prefer_interpolation_to_compose_strings

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/collection.model.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/cached_network_image.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'dart:ui';

class CollectionBlockDesign1 extends StatelessWidget {
  CollectionBlockDesign1({Key? key, required controller, required this.design})
    : _controller = controller,
      super(key: key);

  final dynamic _controller;
  final design;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    var collectionData = _controller.collectionData.value;
    var collectionCatalog = collectionData.collectionCatalog;
    var footer = _controller.template.value['layout'] != null
        ? _controller.template.value['layout']['footer']
        : null;

    return Obx(
      () => Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(Get.context!).brightness == Brightness.dark
                      ? Colors.grey.shade900
                      : Colors.grey.shade50,
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade200, width: 1),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Catalog Download Buttons Section
                    if (_controller.collectionData.value.showDownloadCatalog ==
                            true &&
                        (_controller.collectionData.value?.catalogUrl != null ||
                            _controller
                                    .collectionData
                                    .value
                                    .collectionCatalog !=
                                null)) ...[
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildCatalogDownloadButton(
                            collectionData,
                            collectionCatalog,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],

                    // Catalog Settings Section
                    if (_controller.collectionData.value.catalogSetting !=
                            null &&
                        _controller
                            .collectionData
                            .value
                            .catalogSetting
                            .isNotEmpty) ...[
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (var catalog
                              in _controller
                                  .collectionData
                                  .value
                                  .catalogSetting) ...[
                            _buildCatalogSettingDownloadButton(
                              catalog,
                              catalog.files,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],

                    // Selection Actions Section
                    if (_controller.selectedProducts.value.length > 0) ...[
                      Row(
                        children: [
                          // Expanded(child: _buildMultiBookingButton()),
                          if (_controller.userId != null) ...[
                            const SizedBox(width: 8),
                            Expanded(child: _shareCatalogButton()),
                          ],
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          if (_controller
                                      .collectionData
                                      .value
                                      .showDownloadCatalog ==
                                  true &&
                              _controller.userId != null) ...[
                            Expanded(child: _downloadCatalogButton()),
                            const SizedBox(width: 8),
                          ],
                          if (_controller.userId != null)
                            Expanded(child: _clearSelectionButton()),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              _controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    )
                  : (_controller.productList.value != null &&
                        _controller.productList.value.length > 0)
                  ? Expanded(child: _buildProductList(footer))
                  : const Center(child: Text('No Products Found!')),
              if (footer != null &&
                  footer.isNotEmpty &&
                  themeController.bottomBarType.value == 'design1' &&
                  footer['componentId'] == 'footer-navigation')
                const SizedBox(height: 80),
            ],
          ),

          // Related products
          // if (_controller.allLoaded && _controller.isRelatedProduct.value)
          //   _buildRelatedProductsSliver(),

          // Bottom spacing for footer
        ],
      ),
    );
  }

  Widget _buildProductList(dynamic footer) {
    return Obx(() {
      final productList = _controller.productList.value;
      final viewType = _controller.viewType.value;

      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: _controller.refreshPage,
        child: Stack(
          children: [
            GridView.builder(
              controller: _controller.scrollController,
              itemCount: productList.length,
              cacheExtent: 2000,
              padding: const EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _getCrossAxisCount(viewType),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: _getAspectRatio(viewType),
              ),
              itemBuilder: (context, index) {
                final product = productList[index];
                return RepaintBoundary(
                  key: ValueKey(product.sId),
                  child: ItemCard(
                    index: index,
                    design: design,
                    product: product,
                    controller: _controller,
                  ),
                );
              },
            ),
            _buildLoadingIndicator(),
          ],
        ),
      );
    });
  }

  int _getCrossAxisCount(String viewType) {
    switch (viewType) {
      case 'small':
        return 4;
      case 'large':
        return 1;
      case 'medium':
        return 2;
      default:
        return 2;
    }
  }

  double _getAspectRatio(String viewType) {
    switch (viewType) {
      case 'small':
        return 1.0;
      case 'large':
        return 1.0;
      default:
        return 0.65;
    }
  }

  Widget _buildLoadingIndicator() {
    return Obx(
      () => _controller.loading.value
          ? const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SizedBox(
                height: 80.0,
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildMultiBookingButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xFF1E88E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onPressed: () {
          _controller.openCreateMultiBooking();
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calendar_today, size: 18),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                "Booking (${_controller.selectedProducts.value.length})",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _shareCatalogButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF43A047).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onPressed: () {
          showDialog(
            context: Get.context!,
            builder: (context) => _ShareCatalogDialog(controller: _controller),
          );
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.share, size: 18),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                "Share",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _downloadCatalogButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6F00), Color(0xFFFF8F00)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6F00).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onPressed: () {
          _controller.downloadProductCatalogByProductIds();
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.download, size: 18),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                "Download",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _clearSelectionButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE53935), Color(0xFFEF5350)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE53935).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onPressed: () {
          _controller.selectedProducts.value = [];
          _controller.isMultiSelect.value = false;
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.clear, size: 18),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                "Clear",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCatalogDownloadButton(
    dynamic collectionData,
    dynamic collectionCatalog,
  ) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 5, 0, 5),
      child: collectionCatalog.length == 1
          ? ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 4,
                shadowColor: AppColors.primary.withOpacity(0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              onPressed: () {
                var file = collectionCatalog.first;
                _controller.downloadCatalog(file.fileName, file.fileUrl);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.download, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    collectionData.downloadCatalogButtonName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          : collectionCatalog.length > 1
          ? _buildCatalogDropdown(collectionData, collectionCatalog)
          : const SizedBox.shrink(),
    );
  }

  Widget _buildCatalogSettingDownloadButton(
    CatalogSettingVM catalogSetting,
    List<CatalogSettingFile> collectionCatalog,
  ) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 5, 0, 5),
      child: collectionCatalog.length == 1
          ? ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 4,
                shadowColor: AppColors.primary.withOpacity(0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              onPressed: () {
                var file = collectionCatalog.first;
                _controller.downloadCatalog(file.fileName, file.fileUrl);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.download, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    catalogSetting.buttonName.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          : collectionCatalog.length > 1
          ? _buildCatalogSettingDropdown(catalogSetting, collectionCatalog)
          : const SizedBox.shrink(),
    );
  }

  Widget _buildCatalogSettingDropdown(
    CatalogSettingVM catalogSetting,
    List<CatalogSettingFile> collectionCatalog,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: AppColors.primary,
          value: _controller.selectedCatalog.value.isEmpty
              ? null
              : _controller.selectedCatalog.value,
          hint: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.download, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                catalogSetting.buttonName.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          onChanged: (selectedName) {
            if (selectedName != null) {
              var selectedItem = collectionCatalog.firstWhere(
                (item) => item.customDataName == selectedName,
                orElse: () => CatalogSettingFile(
                  customDataName: '',
                  customDataId: '',
                  fileName: '',
                  fileUrl: '',
                  fileType: '',
                  sId: '',
                ),
              );
              if (selectedItem.sId!.isNotEmpty) {
                _controller.selectedCatalog.value = selectedItem.customDataName;
                _controller.downloadCatalog(
                  selectedItem.fileName,
                  selectedItem.fileUrl,
                );
              }
            }
          },
          items: collectionCatalog.map<DropdownMenuItem<String>>((item) {
            return DropdownMenuItem<String>(
              value: item.customDataName,
              child: Text(
                item.customDataName.toString(),
                style: const TextStyle(color: Colors.white),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildCatalogDropdown(
    dynamic collectionData,
    dynamic collectionCatalog,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: AppColors.primary,
          value: _controller.selectedCatalog.value.isEmpty
              ? null
              : _controller.selectedCatalog.value,
          hint: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.download, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                collectionData.downloadCatalogButtonName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          onChanged: (selectedName) {
            if (selectedName != null) {
              var selectedItem = collectionCatalog.firstWhere(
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
            }
          },
          items: collectionCatalog.map<DropdownMenuItem<String>>((item) {
            return DropdownMenuItem<String>(
              value: item.name,
              child: Text(
                item.name,
                style: const TextStyle(color: Colors.white),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  final _controller;
  final ProductCollectionListVM product;
  final design;
  final index;

  const ItemCard({
    Key? key,
    required this.product,
    required this.index,
    required this.design,
    required dynamic controller,
  }) : _controller = controller,
       super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      onLongPress: _handleLongPress,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(child: _buildProductImage()),
            if (_shouldShowDetails()) ...[
              const SizedBox(height: 8),
              _buildProductDetails(),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  void _handleTap() {
    if (_controller.isMultiSelect.value) {
      _controller.changeSelectedProducts(product.sId);
    } else {
      _controller.navigateToProductDetails(product);
    }
  }

  void _handleLongPress() {
    // if (_controller.collectionData.value.multiBooking == true) {
    _controller.changeSelectedProducts(product.sId);
    _controller.isMultiSelect.value = true;
    // }
  }

  bool _shouldShowDetails() {
    return _controller.viewType.value != 'small';
  }

  Widget _buildProductImage() {
    final themeController = Get.find<ThemeController>();
    final instance = themeController.instance('product');
    final viewType = _controller.viewType.value;

    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: CachedNetworkImageWidget(
            fill: BoxFit.cover,
            image: _getOptimizedImageUrl(),
            width: _getImageWidth(viewType),
          ),
        ),
        if (product.availableForSale == false && viewType != 'small')
          _buildOutOfStockOverlay(),
        if (viewType != 'small') ..._buildOverlayButtons(instance),
      ],
    );
  }

  String _getOptimizedImageUrl() {
    if (product.imageUrl == null) return '';

    return product.imageUrl!;
  }

  int _getImageWidth(String viewType) {
    switch (viewType) {
      case 'small':
        return 100;
      case 'large':
        return 500;
      default:
        return 200;
    }
  }

  List<Widget> _buildOverlayButtons(dynamic instance) {
    return [
      if (instance?['source']?['show-wishlist'] == true) _buildWishlistButton(),
      if (product.ribbon != null) _buildRibbon(),
      Obx(() {
        if (_controller.isMultiSelect.value) {
          return _buildSelectCheckbox();
        }
        return const SizedBox.shrink();
      }),
    ];
  }

  Widget _buildOutOfStockOverlay() {
    return Positioned.fill(
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            color: Colors.white.withOpacity(0.85),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red, width: 2),
                ),
                child: const Text(
                  "OUT OF STOCK",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectCheckbox() {
    return Positioned(
      top: product.ribbon != null ? 40.0 : 10.0,
      left: 10,
      child: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Checkbox(
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            value: _controller.selectedProducts.contains(product.sId),
            onChanged: (_) => _controller.changeSelectedProducts(product.sId),
          ),
        ),
      ),
    );
  }

  Widget _buildRibbon() {
    return Positioned(
      top: 12,
      left: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(
                int.parse(product.ribbon!.colorCode!.replaceAll('#', '0xff')),
              ),
              Color(
                int.parse(product.ribbon!.colorCode!.replaceAll('#', '0xff')),
              ).withOpacity(0.8),
            ],
          ),
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(
                int.parse(product.ribbon!.colorCode!.replaceAll('#', '0xff')),
              ).withOpacity(0.5),
              blurRadius: 8,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Text(
          product.ribbon!.name.toString(),
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _buildWishlistButton() {
    return Positioned(
      top: 10,
      right: 10,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: IconButton(
          autofocus: _controller.wishlistFlag.value,
          icon: _controller.getWishListonClick(product)
              ? const Icon(Icons.favorite)
              : const Icon(Icons.favorite_border),
          iconSize: 22,
          color: _controller.getWishListonClick(product)
              ? Colors.red
              : Colors.grey.shade600,
          onPressed: () {
            _controller.openWishListPopup(product.sId, product);
          },
        ),
      ),
    );
  }

  Widget _buildProductDetails() {
    final themeController = Get.find<ThemeController>();
    final instance = themeController.instance('product');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.productName.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              height: 1.3,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          if (product.showPrice == true) ...[buildRietailProductPrice(product)],

          if (instance != null &&
              instance['source']['show-variants'] == true) ...[
            buildAvailableOptions(product),
          ],
        ],
      ),
    );
  }

  buildAvailableOptions(ProductCollectionListVM product) {
    List<ProductSizeOptions> options = _controller.getAvailableOptions(product);
    if (options.isNotEmpty) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          height: 50,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var variant in options)
                  Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 3,
                            horizontal: 5,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: variant.isAvailable!
                                  ? const Color.fromARGB(255, 198, 198, 198)
                                  : Colors.grey,
                              width: 1.0,
                            ),
                          ),
                          child: Text(
                            variant.name.toString(),
                            style: TextStyle(
                              color: variant.isAvailable! ? null : Colors.grey,
                              fontSize: 12,
                              fontWeight: variant.isAvailable!
                                  ? FontWeight.normal
                                  : FontWeight.bold,
                            ),
                          ),
                        ),
                        if (!variant.isAvailable!)
                          const Positioned.fill(
                            child: Divider(color: Colors.grey, thickness: 1.0),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    } else {
      return Container();
    }
  }

  Column buildRietailProductPrice(product) {
    final brightness = Theme.of(Get.context!).brightness;
    final productSettingController = Get.find<ProductSettingController>();
    final productSetting = productSettingController.productSetting.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.start,
          runAlignment: WrapAlignment.start,
          spacing: 8,
          children: [
            if (product.type == 'set' || product.type == 'pack') ...[
              Container(
                child: productSetting.priceDisplayType == 'mrp'
                    ? Text(
                        'MRP : ${product.price.currencySymbol}${product.price?.mrp}${product.type == "pack" || product.type == "set" ? " / piece" : ""}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: AppColors.primary,
                        ),
                      )
                    : Text(
                        '${product.price.currencySymbol}${product.price?.sellingPrice}${product.type == "pack" || product.type == "set" ? " / piece" : ""}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: AppColors.primary,
                        ),
                      ),
              ),
            ] else if (product.type != 'set' && product.type != 'pack') ...[
              if (productSetting.priceDisplayType == 'mrp-and-selling-price' &&
                  product.price.mrp != 0 &&
                  product.price.mrp != null &&
                  product.price.mrp != product.price.sellingPrice)
                Text(
                  product.price.currencySymbol + product.price.mrp.toString(),
                  style: TextStyle(
                    decoration: TextDecoration.lineThrough,
                    decorationColor: Colors.grey,
                    decorationThickness: 2,
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              if (productSetting.priceDisplayType == 'mrp') ...[
                Text(
                  "MRP : " +
                      product.price.currencySymbol +
                      product.price.mrp.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppColors.primary,
                  ),
                ),
              ] else ...[
                Text(
                  product.price.currencySymbol +
                      product.price.sellingPrice.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildDiscountBadge(double mrp, double sellingPrice) {
    if (mrp <= sellingPrice) return const SizedBox.shrink();

    final discount = ((mrp - sellingPrice) / mrp * 100).round();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$discount% OFF',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _ShareCatalogDialog extends StatelessWidget {
  _ShareCatalogDialog({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final dynamic _controller;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 24,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.share,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Share Catalogue',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.close, size: 20),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
      content: Obx(
        () => Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Select Option',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _controller.selectedCatalogOption.value,
                items: const [
                  DropdownMenuItem(
                    value: 'email',
                    child: Text('Share via Email'),
                  ),
                  DropdownMenuItem(
                    value: 'whatsapp',
                    child: Text('Share via Whatsapp'),
                  ),
                ],
                onChanged: (val) {
                  _controller.selectedCatalogOption.value = val!;
                },
                dropdownColor: Colors.white,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Please select an option';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              if (_controller.selectedCatalogOption.value == 'email') ...[
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Email Address',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _controller.catalogEmailController,
                  decoration: InputDecoration(
                    hintText: 'Enter Email Address',
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: AppColors.primary,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.primary),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
              ],
              if (_controller.selectedCatalogOption.value == 'whatsapp') ...[
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'WhatsApp Number',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _controller.catalogWhatsappController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'Enter WhatsApp Number',
                    prefixIcon: const Icon(
                      Icons.phone_outlined,
                      color: AppColors.primary,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.primary),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'WhatsApp number is required';
                    }
                    if (!RegExp(r'^\d{10,}$').hasMatch(value)) {
                      return 'Enter a valid number';
                    }
                    return null;
                  },
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 4,
              shadowColor: AppColors.primary.withOpacity(0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _controller.shareCatalog();
              }
            },
            icon: const Icon(Icons.send, size: 20),
            label: const Text(
              'Share',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
