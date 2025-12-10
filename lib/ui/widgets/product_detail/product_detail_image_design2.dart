// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/models/banner_model.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/carousel_product_image_slider.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/image_viewer.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class ProductDetailImageDesign2 extends StatelessWidget {
  const ProductDetailImageDesign2({Key? key, this.tag, required controller})
    : _controller = controller,
      super(key: key);

  final String? tag;
  final _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () =>
          _controller.isLoading.value &&
              _controller.productPackImage.length == 0
          ? Container()
          : Container(
              height: SizeConfig.screenHeight * 0.57,
              width: SizeConfig.screenWidth,
              color: AppColors.cardBackground,
              child: CarouselProductImageSlider(
                press: (data) {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      int imageIndex = data['index'] is MapEntry
                          ? data['index'].key
                          : data['index'];

                      return ImageViewer(
                        imageIndex: imageIndex,
                        gallery: _controller.productPackImage.value,
                      );
                    },
                  );
                },
                bannerList:
                    _controller.productPackImage.value
                        as List<ImageSliderVWModel>,
                autoPlay: false,
                aspectRatio: 0.75,
                imageBaseUri: '',
                height: SizeConfig.screenHeight * 0.57,
                borderRadius: 0,
              ),
            ),
    );
  }
}
