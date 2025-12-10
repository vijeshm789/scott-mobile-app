// ignore_for_file: invalid_use_of_protected_member, non_constant_identifier_names, unused_element, unused_local_variable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/config/config.dart';
import 'package:scott_mobile_app/controllers/collection_filter_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_block_design1.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_menu_design1.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_sort_design1.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_top_filter.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_top_filter_design2.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/error_image.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/image_placeholder.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class CollectionBlocks extends StatelessWidget {
  CollectionBlocks({Key? key, required this.controller}) : super(key: key);

  final dynamic controller;
  final themeController = Get.find<ThemeController>();
  final f_controller = Get.find<CollectionFilterController>();

  Widget _buildBannerWidget(List<dynamic> banners, collectionName) {
    if (banners.isEmpty) return const SizedBox.shrink();
    return Column(
      children: banners.map((banner) {
        final imageUrl = controller.changeImageUrl(banner.image, banner.type);
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(0)),
          child: CachedNetworkImage(
            cacheKey: imageUrl,
            imageUrl: '$rietailImageUrl${banner.imageId}/${banner.image}',
            errorWidget: (_, __, ___) => const ErrorImage(),
            fit: BoxFit.cover,
            width: double.infinity,
            alignment: Alignment.topCenter,
            placeholder: (_, __) => Container(
              constraints: BoxConstraints(
                minHeight: SizeConfig.screenWidth / 2,
              ),
              child: const Center(child: ImagePlaceholder()),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMenuComponent(Map<String, dynamic> item) {
    if (item['instanceId'] == 'design1' &&
        item['visibility']['hide'] == false &&
        controller.collectionMenu.value.isNotEmpty) {
      return CollectionMenuDesign1(controller: controller, design: item);
    }
    return const SizedBox.shrink();
  }

  Widget _buildProductListComponent(Map<String, dynamic> item) {
    if (item['visibility']['hide'] == true) {
      return const SizedBox.shrink();
    }

    Widget child;
    switch (item['instanceId']) {
      case 'design1':
        child = CollectionBlockDesign1(controller: controller, design: item);
        break;
      default:
        return const SizedBox.shrink();
    }

    return child;
  }

  Widget _buildFilterAndSortComponents(List<Map<String, dynamic>> blocks) {
    final filterItem = blocks.firstWhereOrNull(
      (item) =>
          item['componentId'] == 'product-filter-component' &&
          item['visibility']['hide'] == false,
    );
    final sortItem = blocks.firstWhereOrNull(
      (item) =>
          item['componentId'] == 'collection-sort-component' &&
          item['visibility']['hide'] == false,
    );

    if ((filterItem != null && filterItem["instanceId"] == "design2") ||
        (sortItem != null && sortItem["instanceId"] == "design2") ||
        (filterItem == null && sortItem == null)) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      color: Colors.grey.shade50,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey.shade600, size: 20),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: TextField(
                      style: TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Search products...',
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (filterItem != null && filterItem["instanceId"] == "design1") ...[
            const SizedBox(width: 10),
            _buildButton('Filters', Icons.filter_list, () {
              controller.openTopFilter(Get.context!, controller);
            }),
          ],
          if (sortItem != null && sortItem["instanceId"] == "design1") ...[
            const SizedBox(width: 10),
            _buildButton('Sort', Icons.sort, () {
              controller.showSortBottomSheet(Get.context!);
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildFilterAndSortComponents4(List<Map<String, dynamic>> blocks) {
    final filterItem = blocks.firstWhereOrNull(
      (item) =>
          item['componentId'] == 'product-filter-component' &&
          item['visibility']['hide'] == false,
    );
    final sortItem = blocks.firstWhereOrNull(
      (item) =>
          item['componentId'] == 'collection-sort-component' &&
          item['visibility']['hide'] == false,
    );
    final filters = controller.selectedFilter.value.where(
      (element) => element.fieldName != 'sortBy',
    );

    if ((filterItem != null && filterItem["instanceId"] == "design2") ||
        (sortItem != null && sortItem["instanceId"] == "design2") ||
        (filterItem == null && sortItem == null)) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      color: Colors.grey.shade50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Sort By button on the left
          if (sortItem != null &&
              sortItem["instanceId"] == "design4" &&
              controller.sortSetting.value.isNotEmpty)
            _buildButton(
              controller.selectedSortValue.value.name,
              Icons.sort,
              () {
                controller.showSortBottomSheet(Get.context!);
              },
            ),

          // Spacer
          const Spacer(),

          // Filters button on the right
          if (filterItem != null &&
              (filterItem["instanceId"] == "design4" ||
                  filterItem["instanceId"] == "design5"))
            _buildButton('Filters (${filters.length})', Icons.filter_list, () {
              controller.openTopFilter(Get.context!, controller);
            }),
        ],
      ),
    );
  }

  Widget _buildButton(String label, IconData icon, VoidCallback onPressed) {
    return SizedBox(
      height: 42,
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          side: BorderSide(color: Colors.grey.shade400, width: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        ),
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildFilterAndSortDesign3(List<Map<String, dynamic>> blocks) {
    final filterItem = blocks.firstWhereOrNull(
      (item) =>
          item['componentId'] == 'product-filter-component' &&
          item['instanceId'] == 'design3' &&
          item['visibility']?['hide'] == false,
    );
    final sortItem = blocks.firstWhereOrNull(
      (item) =>
          item['componentId'] == 'collection-sort-component' &&
          item['instanceId'] == 'design3' &&
          item['visibility']?['hide'] == false,
    );

    if (filterItem == null && sortItem == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          if (filterItem != null)
            Expanded(
              child: _buildButton('Filters', Icons.filter_list, () {
                controller.openTopFilter(Get.context!, controller);
              }),
            ),
          if (filterItem != null && sortItem != null) const SizedBox(width: 12),
          if (sortItem != null)
            Expanded(
              child: InkWell(
                onTap: () => controller.showSortBottomSheet(Get.context!),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        controller.selectedSortValue.value != null
                            ? iconByType(
                                controller.selectedSortValue.value.type,
                              )
                            : Icons.sort,
                        size: 18,
                        color: Colors.black87,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Sort By',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  IconData iconByType(dynamic type) {
    switch (type) {
      case 1:
        return Icons.trending_up;
      case 2:
        return Icons.access_time;
      case 3:
        return CupertinoIcons.sort_down;
      case 4:
        return CupertinoIcons.sort_up;
      case 5:
        return CupertinoIcons.sort_down_circle;
      case 6:
        return CupertinoIcons.sort_up_circle;
      default:
        return CupertinoIcons.sort_down;
    }
  }

  Widget _buildFilterComponent(Map<String, dynamic> item) {
    if (item['instanceId'] == 'design1' &&
        item['visibility']['hide'] == false) {
      return CollectionTopFilter(
        controller: controller,
        f_controller: f_controller,
        backgroundColor: Colors.white,
      );
    } else if (item['instanceId'] == 'design2' &&
        item['visibility']['hide'] == false) {
      return CollectionTopFilterDesign2(design: item, controller: controller);
    }
    return const SizedBox.shrink();
  }

  Widget _buildCollectionSortComponent(Map<String, dynamic> item) {
    if (item['instanceId'] == 'design1' &&
        item['visibility']['hide'] == false) {
      return CollectionSortDesign1(controller: controller, design: item);
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final blocks = controller.template.value['layout']['blocks'] as List;
      final banners = controller.collectionData.value.banners ?? [];
      final collectionName =
          controller.collectionData.value.collectionName ?? '';
      final typedBlocks = List<Map<String, dynamic>>.from(blocks);

      final hasFilterDesign1 = typedBlocks.any(
        (item) =>
            item['componentId'] == 'product-filter-component' &&
            item['instanceId'] == 'design1' &&
            item['visibility']?['hide'] == false,
      );

      final hasSortDesign1 = typedBlocks.any(
        (item) =>
            item['componentId'] == 'collection-sort-component' &&
            item['instanceId'] == 'design1' &&
            item['visibility']?['hide'] == false,
      );

      final hasFilterDesign3 = typedBlocks.any(
        (item) =>
            item['componentId'] == 'product-filter-component' &&
            item['instanceId'] == 'design3' &&
            item['visibility']?['hide'] == false,
      );

      final hasSortDesign3 = typedBlocks.any(
        (item) =>
            item['componentId'] == 'collection-sort-component' &&
            item['instanceId'] == 'design3' &&
            item['visibility']?['hide'] == false,
      );

      final hasFilterDesign4 = typedBlocks.any(
        (item) =>
            item['componentId'] == 'product-filter-component' &&
            item['instanceId'] == 'design4' &&
            item['visibility']?['hide'] == false,
      );

      final hasSortDesign4 = typedBlocks.any(
        (item) =>
            item['componentId'] == 'collection-sort-component' &&
            item['instanceId'] == 'design4' &&
            item['visibility']?['hide'] == false,
      );

      final hasFilterDesign5 = typedBlocks.any(
        (item) =>
            item['componentId'] == 'product-filter-component' &&
            item['instanceId'] == 'design5' &&
            item['visibility']?['hide'] == false,
      );

      return Scaffold(
        body: Column(
          children: [
            // Banner section
            _buildBannerWidget(banners, collectionName),

            // Filter and Sort Controls
            // if (hasFilterDesign1 || hasSortDesign1)
            //   _buildFilterAndSortComponents(typedBlocks),
            // if (hasFilterDesign4 && hasSortDesign4 ||
            //     hasFilterDesign5 && hasSortDesign4)
            //   _buildFilterAndSortComponents4(typedBlocks),

            // Dynamic content blocks
            ...typedBlocks.map((item) {
              // Skip filter/sort components already rendered above
              // if ((hasFilterDesign1 || hasSortDesign1) &&
              //     (item['componentId'] == 'product-filter-component' &&
              //         item['instanceId'] == 'design1' ||
              //      item['componentId'] == 'collection-sort-component' &&
              //         item['instanceId'] == 'design1')) {
              //   return const SizedBox.shrink();
              // }

              // if ((hasFilterDesign3 && hasSortDesign3) &&
              //     (item['componentId'] == 'product-filter-component' &&
              //         item['instanceId'] == 'design3' ||
              //      item['componentId'] == 'collection-sort-component' &&
              //         item['instanceId'] == 'design3')) {
              //   return const SizedBox.shrink();
              // }

              // Render components based on type
              switch (item['componentId']) {
                case 'product-filter-component':
                  return _buildFilterComponent(item);
                case 'collection-sort-component':
                  return _buildCollectionSortComponent(item);
                case 'collection-menu-component':
                  return _buildMenuComponent(item);
                case 'product-list-component':
                  return Expanded(child: _buildProductListComponent(item));
                default:
                  return const SizedBox.shrink();
              }
            }),
          ],
        ),
        bottomNavigationBar: (hasFilterDesign3 && hasSortDesign3)
            ? Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      offset: const Offset(0, -2),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: _buildFilterAndSortDesign3(typedBlocks),
              )
            : null,
      );
    });
  }
}
