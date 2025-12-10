// ignore_for_file: unnecessary_null_comparison, dead_code

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/proposal_detail_controller.dart';
import 'package:scott_mobile_app/ui/widgets/proposal_detail/proposal_address.dart';
import 'package:scott_mobile_app/ui/widgets/proposal_detail/proposal_information.dart';
import 'package:scott_mobile_app/ui/widgets/proposal_detail/proposal_product_details.dart';
import 'package:scott_mobile_app/ui/widgets/proposal_detail/proposal_summary.dart';
import 'package:scott_mobile_app/utils/constants.dart'; // Import GetX package

class ProposalDetailDesign1 extends StatelessWidget {
  const ProposalDetailDesign1({
    Key? key,
    required ProposalDetailController controller,
  }) : _controller = controller,
       super(key: key);

  final ProposalDetailController _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => _controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : _controller.proposalDetail != null
          ? RefreshIndicator(
              color: AppColors.primary,
              onRefresh: _controller.refreshPage,
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProposalInformation(
                        orderDetail: _controller.proposalDetail.value,
                      ),
                      const SizedBox(height: 10),
                      ProposalProductDetails(
                        products: _controller.proposalDetail.value.products,
                      ),
                      const SizedBox(height: 10),
                      if (_controller.proposalDetail.value.shippingAddress !=
                          null) ...[
                        ProposalAddress(
                          title: "Shipping Address",
                          address:
                              _controller.proposalDetail.value.shippingAddress!,
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (_controller.proposalDetail.value.billingAddress !=
                          null) ...[
                        ProposalAddress(
                          title: "Billing Address",
                          address:
                              _controller.proposalDetail.value.billingAddress!,
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (_controller.proposalDetail.value.price != null) ...[
                        ProposalSummary(
                          price: _controller.proposalDetail.value.price!,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            )
          : const Center(child: Text('No Orders Found')),
    );
  }
}
