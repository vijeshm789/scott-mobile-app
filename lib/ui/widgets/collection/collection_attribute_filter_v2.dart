// ignore_for_file: invalid_use_of_protected_member, unnecessary_null_comparison, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/collection_filter_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class CollectionAttributeFilterV2 extends StatefulWidget {
  const CollectionAttributeFilterV2({
    Key? key,
    required this.filterAttribute,
    required controller,
  }) : _cController = controller,
       super(key: key);
  final _cController;

  final dynamic filterAttribute;
  @override
  _AttributeFilterState createState() => _AttributeFilterState();
}

class _AttributeFilterState extends State<CollectionAttributeFilterV2>
    with SingleTickerProviderStateMixin {
  bool showSubValues = false;
  late CollectionFilterController _controller;
  String? selectedCategory;
  List? fieldValue;
  int? selectedIndex;
  Map<int, bool> expandedState = {};
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<CollectionFilterController>();
    if (_controller.filterAttribute.isNotEmpty) {
      selectedCategory = _controller.filterAttribute[0].fieldName;
      fieldValue = _controller.filterAttribute[0].fieldValue;
      selectedIndex = 0;
    }

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  int getSelectedCount(fieldName) {
    if (_controller.selectedFilterAttr.value.isNotEmpty) {
      return _controller.selectedFilterAttr.value
          .where((item) => item.fieldName == fieldName)
          .length;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Sidebar - Filter Categories
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              border: Border(
                right: BorderSide(
                  color: Colors.black.withOpacity(0.06),
                  width: 1,
                ),
              ),
            ),
            width: MediaQuery.of(context).size.width * 0.32,
            child: ListView.builder(
              itemCount: _controller.filterAttribute.length,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemBuilder: (context, index) {
                bool isSelected =
                    selectedCategory ==
                    _controller.filterAttribute[index].fieldName;
                int selectedCount = getSelectedCount(
                  _controller.filterAttribute[index].fieldName,
                );
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        selectedCategory =
                            _controller.filterAttribute[index].fieldName;
                        fieldValue =
                            _controller.filterAttribute[index].fieldValue;
                        selectedIndex = index;
                        expandedState.clear();
                        _slideController.forward(from: 0);
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected
                            ? Border.all(
                                color: AppColors.primary.withOpacity(0.2),
                                width: 1.5,
                              )
                            : null,
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _controller
                                      .filterAttribute[index]
                                      .labelName,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isSelected
                                        ? AppColors.primary
                                        : const Color(0xFF4A4A4A),
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w600,
                                    letterSpacing: 0.2,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (selectedCount > 0)
                                Container(
                                  margin: const EdgeInsets.only(left: 6),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: isSelected
                                          ? [
                                              AppColors.primary,
                                              AppColors.primary.withOpacity(0.8),
                                            ]
                                          : [
                                              Colors.grey.shade400,
                                              Colors.grey.shade500,
                                            ],
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '$selectedCount',
                                    style: const TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      height: 1,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Right Side - Filter Values (Single Selection)
          Expanded(
            child: SlideTransition(
              position: _slideAnimation,
              child: Container(
                color: Colors.white,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section Header
                      Container(
                        padding: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.black.withOpacity(0.06),
                              width: 1.5,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 3,
                              height: 18,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.primary.withOpacity(0.6),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _controller.toCamelCase(selectedCategory ?? ''),
                                style: const TextStyle(
                                  color: Color(0xFF1A1A1A),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Filter Options
                      if (fieldValue == null || fieldValue!.isEmpty)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 40),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.filter_alt_outlined,
                                  size: 48,
                                  color: Colors.grey.shade300,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'No filters available',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade500,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 10,
                          children: List.generate(fieldValue!.length, (index) {
                            final isSelected = checkIsSelected(
                              _controller.filterAttribute[selectedIndex!].fieldName,
                              fieldValue![index].attributeFieldValue,
                            );

                            return Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () {
                                  setState(() {
                                    fieldValue![index].checked =
                                        !fieldValue![index].checked;
                                    if (selectedIndex != null &&
                                        selectedIndex! <
                                            _controller.filterAttribute.length) {
                                      _controller.updateFilterV1(
                                        _controller
                                            .filterAttribute[selectedIndex!]
                                            .fieldName,
                                        fieldValue![index].attributeFieldValue,
                                        widget._cController,
                                      );
                                    }
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: isSelected
                                        ? LinearGradient(
                                            colors: [
                                              AppColors.primary,
                                              AppColors.primary.withOpacity(0.85),
                                            ],
                                          )
                                        : null,
                                    color: isSelected
                                        ? null
                                        : const Color(0xFFF8F8F8),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : Colors.black.withOpacity(0.08),
                                      width: isSelected ? 1.5 : 1,
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: AppColors.primary.withOpacity(0.25),
                                              blurRadius: 8,
                                              offset: const Offset(0, 3),
                                            ),
                                          ]
                                        : null,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (isSelected)
                                        Padding(
                                          padding: const EdgeInsets.only(right: 8),
                                          child: Container(
                                            padding: const EdgeInsets.all(2),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withOpacity(0.25),
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.check_rounded,
                                              size: 14,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      Flexible(
                                        child: Text(
                                          fieldValue![index].attributeFieldValue,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: isSelected
                                                ? FontWeight.w600
                                                : FontWeight.w500,
                                            color: isSelected
                                                ? Colors.white
                                                : const Color(0xFF2D2D2D),
                                            letterSpacing: 0.2,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  bool checkIsSelected(fieldName, fieldValue) {
    if (_controller.selectedFilterAttr.value.isNotEmpty) {
      return _controller.selectedFilterAttr.value.any(
        (element) =>
            element.fieldName == fieldName && element.fieldValue == fieldValue,
      );
    }
    return false;
  }
}
