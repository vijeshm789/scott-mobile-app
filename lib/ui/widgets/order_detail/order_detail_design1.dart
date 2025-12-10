// ignore_for_file: unnecessary_null_comparison, dead_code

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/order_detail_controller.dart';
import 'package:scott_mobile_app/ui/widgets/order_detail/order_address.dart';
import 'package:scott_mobile_app/ui/widgets/order_detail/order_information.dart';
import 'package:scott_mobile_app/ui/widgets/order_detail/order_product_details.dart';
import 'package:scott_mobile_app/ui/widgets/order_detail/order_summary.dart';
import 'package:scott_mobile_app/utils/constants.dart'; // Import GetX package

class OrderDetailDesign1 extends StatelessWidget {
  const OrderDetailDesign1({
    Key? key,
    required OrderDetailController controller,
  }) : _controller = controller,
       super(key: key);

  final OrderDetailController _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => _controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : _controller.orderDetail != null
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
                      OrderInformation(
                        controller: _controller,
                        orderDetail: _controller.orderDetail.value,
                      ),
                      const SizedBox(height: 10),
                      OrderProductDetails(
                        products: _controller.orderDetail.value.products,
                      ),
                      const SizedBox(height: 10),
                      if (_controller.orderDetail.value.shippingAddress !=
                          null) ...[
                        OrderAddress(
                          title: "Shipping Address",
                          address:
                              _controller.orderDetail.value.shippingAddress!,
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (_controller.orderDetail.value.billingAddress !=
                          null) ...[
                        OrderAddress(
                          title: "Billing Address",
                          address:
                              _controller.orderDetail.value.billingAddress!,
                        ),
                        const SizedBox(height: 10),
                      ],
                      if (_controller.orderDetail.value.price != null) ...[
                        OrderSummary(
                          price: _controller.orderDetail.value.price!,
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
