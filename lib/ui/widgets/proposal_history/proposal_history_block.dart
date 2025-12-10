// ignore_for_file: invalid_use_of_protected_member, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/proposal_history/proposal_history_body.dart';

class ProposalHistoryBlock extends StatelessWidget {
  ProposalHistoryBlock({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var blocks = _controller.template.value['layout']['blocks'];
      return Column(
        children: [
          for (var item in blocks)
            if (item['componentId'] == 'proposal-list-component') ...[
              if (item['instanceId'] == 'design1' &&
                  item['visibility']['hide'] == false)
                Expanded(child: ProposalHistoryBody(controller: _controller)),
            ],
        ],
      );
    });
  }
}
