// ignore_for_file: deprecated_member_use, invalid_use_of_protected_member, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/profile_controller.dart';
import 'package:scott_mobile_app/ui/widgets/my_profile/my_profile_body.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class MyProfileBlocks extends StatelessWidget {
  // final _controller = Get.find<LoginV1Controller>();
  final _controller = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    var template = _controller.template.value;
    final blocks = template['layout']?['blocks'] ?? [];
    // print("header-===-===============0--------->>>> ${blocks.toString()}");

    return Obx(
      () => Column(
        children: [
          if (_controller.isLoading.value)
            LinearProgressIndicator(
              backgroundColor:
                  (brightness == Brightness.dark &&
                      AppColors.primary == Colors.black)
                  ? Colors.white
                  : Color.fromRGBO(
                      AppColors.primary.red,
                      AppColors.primary.green,
                      AppColors.primary.blue,
                      0.2,
                    ),
              color: AppColors.primary,
            ),
          Expanded(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: brightness == Brightness.dark
                  ? Colors.black
                  : Colors.white,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Combined Image + Title + Description (design3 case)
                    for (var block in blocks)
                      if (block['componentId'] == 'form-component' &&
                          block['instanceId'] == 'design3') ...[
                        if (block['source'] != null) ...[
                          for (var imgBlock in blocks)
                            if (imgBlock['componentId'] == 'image-component' &&
                                imgBlock['source']?['image'] != null &&
                                imgBlock['source']['image']
                                    .toString()
                                    .isNotEmpty)
                              Stack(
                                children: [
                                  Image.network(
                                    imgBlock['source']['image'],
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),

                                  // Overlay text in exact center
                                  Positioned.fill(
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (block['source']['title'] != null)
                                            Text(
                                              block['source']['title'],
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          if (block['source']['description'] !=
                                              null) ...[
                                            const SizedBox(height: 8),
                                            Text(
                                              block['source']['description'],
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                        ],
                      ],

                    /// Forms
                    for (var block in blocks)
                      // if (block['componentId'] == 'form-component') ...[
                      if (block['instanceId'] == 'design1') ...[
                        // MyProfileV1Body(controller: _controller),
                        MyProfileBody(controller: _controller),
                        // MyProfileDesign2(controller: _controller),
                      ]
                      // else if (block['instanceId'] == 'design2') ...[
                      //   MyProfileV1Design2(controller: _controller),
                      // ]
                      else ...[
                        // Text("Unknown form design: ${block['instanceId']}"),
                        MyProfileBody(controller: _controller),
                      ],
                    // ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
