// ignore_for_file: unnecessary_null_comparison, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/checkout_controller.dart';
import 'package:scott_mobile_app/controllers/order_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_payment_summary.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_product_details.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_shipping_option.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_summary_address.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class CheckoutSummary extends StatelessWidget {
  CheckoutSummary({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final CheckoutController _controller;
  final themeController = Get.find<ThemeController>();
  final orderSettingController = Get.find<OrderSettingController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var footer = _controller.template.value['layout'] != null
          ? _controller.template.value['layout']['footer']
          : null;
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            CheckoutPaymentSummary(
              orderSummary: _controller.checkoutData.value.orderSummary!,
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: const Divider(),
            ),
            if (_controller.checkoutData.value.shipping?.shippingRates !=
                    null &&
                _controller
                    .checkoutData
                    .value
                    .shipping!
                    .shippingRates!
                    .isNotEmpty) ...[
              CheckoutShippingOption(
                shippingRates:
                    _controller.checkoutData.value.shipping!.shippingRates,
                selectedShippingRateId: _controller
                    .checkoutData
                    .value
                    .shipping!
                    .selectedShippingRateId,
                controller: _controller,
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                child: const Divider(),
              ),
            ],
            CheckoutSummaryAddress(address: _controller.selectedAddress.value),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: const Divider(),
            ),
            CheckoutProductDetails(
              products: _controller.checkoutData.value.products,
            ),
            const SizedBox(height: 24),

            // Place Order Button
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  // if (orderSettingController.orderSetting.value.orderType ==
                  //     'order') {
                  _controller.placeOrder();
                  // } else {
                  //   _controller.createBooking();
                  // }
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 24,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0.85),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.check_circle_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        'Place Order',
                        // orderSettingController.orderSetting.value.orderType == 'order'
                        //     ? 'Place Order'
                        //     : 'Book Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (footer != null &&
                footer.isNotEmpty &&
                themeController.bottomBarType.value == 'design1' &&
                footer['componentId'] == 'footer-navigation')
              const SizedBox(height: 80),
          ],
        ),
      );
    });
  }
}
