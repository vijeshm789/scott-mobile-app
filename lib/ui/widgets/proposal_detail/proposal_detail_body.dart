// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/proposal_detail_controller.dart';
import 'package:scott_mobile_app/ui/widgets/proposal_detail/proposal_detail_design1.dart';

class ProposalDetailBody extends StatelessWidget {
  final ProposalDetailController _controller;

  const ProposalDetailBody({
    Key? key,
    required ProposalDetailController controller,
  }) : _controller = controller,
       super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var instanceId = _controller.template.value['instanceId'];
      if (instanceId == 'design1')
        return ProposalDetailDesign1(controller: _controller);
      else
        return ProposalDetailDesign1(controller: _controller);
    });
  }
}
