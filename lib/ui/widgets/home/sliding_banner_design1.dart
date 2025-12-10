import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/banner_model.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/carousel_image_slider.dart';

class SlidingBannerDesign1 extends StatelessWidget {
  SlidingBannerDesign1({
    Key? key,
    required this.design,
    required dynamic controller,
  }) : _controller = controller,
       super(key: key);

  final dynamic _controller;
  final Map<String, dynamic> design;
  final ThemeController _themeController = Get.find<ThemeController>();

  List<ImageSliderVWModel> _buildBannerList() {
    final List<ImageSliderVWModel> bannerSliderList = [];
    final lists = design['source']['lists'] as List;

    for (final element in lists) {
      if (element['visibility']['hide'] == false) {
        final image = element['image'];
        final link = element['link']?['value'];
        final kind = element['link']?['kind'];

        bannerSliderList.add(
          ImageSliderVWModel(
            element['title'],
            image,
            link,
            kind,
            element['title'],
          ),
        );
      }
    }
    return bannerSliderList;
  }

  @override
  Widget build(BuildContext context) {
    final bannerSliderList = _buildBannerList();
    if (bannerSliderList.isEmpty) return SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CarouselImageSlider(
          bannerList: bannerSliderList,
          autoPlay: true,
          press: (data) => _controller.navigateByUrlType({
            "value": data['data'].link,
            'kind': data['data'].kind,
          }),
          imageBaseUri: '',
          height: _themeController.defaultStyle(
            'height',
            design['style']['height'],
          ),
          aspectRatio: _themeController.defaultStyle(
            'aspectRatio',
            design['style']['aspectRatio'],
          ),
          borderRadius: 0,
        ),
        const SizedBox(height: 5),
      ],
    );
  }
}
