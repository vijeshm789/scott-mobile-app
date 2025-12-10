// ignore_for_file: unnecessary_null_comparison, invalid_use_of_protected_member, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/models/banner_model.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/carousel_image_slider.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/image_viewer.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class ProductDetailImageDesign1 extends StatelessWidget {
  ProductDetailImageDesign1({
    Key? key,
    required this.design,
    required controller,
  }) : _controller = controller,
       super(key: key);
  final _controller;

  final design;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () =>
          _controller.isLoading.value &&
              _controller.productPackImage.length == 0
          ? Container()
          : Stack(
              children: [
                // Main image container
                Container(
                  height: SizeConfig.screenHeight * 0.6,
                  width: SizeConfig.screenWidth,
                  color: AppColors.cardBackground,
                  child: Stack(
                    children: [
                      // Image slider
                      CarouselImageSlider(
                        press: (data) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return ImageViewer(
                                imageIndex: data['index'],
                                gallery: _controller.productPackImage.value,
                              );
                            },
                          );
                        },
                        aspectRatio: 0.75,
                        type: 'product',
                        bannerList:
                            _controller.productPackImage.value
                                as List<ImageSliderVWModel>,
                        autoPlay: false,
                        imageBaseUri: '',
                        height: SizeConfig.screenHeight * 0.65,
                        borderRadius: 0,
                      ),

                      // Zoom indicator
                      Positioned(
                        bottom: AppDimensions.padding,
                        left: AppDimensions.padding,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingSmall,
                            vertical: AppDimensions.paddingSmall,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
                            border: Border.all(
                              color: AppColors.divider,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.divider.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.zoom_in,
                                size: AppDimensions.iconSizeSmall,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: AppDimensions.paddingSmall),
                              Text(
                                'Tap to zoom',
                                style: AppTextStyles.caption,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Share button
                if (design['source']['show-share'] == true)
                  Positioned(
                    top: AppDimensions.padding,
                    right: AppDimensions.padding,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.divider.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                        border: Border.all(
                          color: AppColors.divider,
                        ),
                      ),
                      child: IconButton(
                        onPressed: () {
                          _controller.shareImageFromUrl();
                        },
                        icon: const Icon(
                          Icons.share_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),

                // Wishlist/Favorite button
                if (design['source']['show-share'] == true)
                  Positioned(
                    top: 70,
                    right: AppDimensions.padding,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.divider.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                        border: Border.all(
                          color: AppColors.divider,
                        ),
                      ),
                      child: IconButton(
                        onPressed: () {
                          // Add wishlist functionality
                        },
                        icon: const Icon(
                          Icons.favorite_border_rounded,
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
