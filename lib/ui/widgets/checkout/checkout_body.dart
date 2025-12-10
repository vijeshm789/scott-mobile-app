// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/checkout_controller.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_address.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_summary.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class CheckoutBody extends StatelessWidget {
  const CheckoutBody({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final CheckoutController _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        // physics: AlwaysScrollableScrollPhysics(),
        child:
            (_controller.checkoutData.value.products != null &&
                _controller.checkoutData.value.products.isNotEmpty)
            ? Container(
                padding: const EdgeInsets.all(10),
                child: _controller.currentStage.value == 'address'
                    ? CheckoutAddress(controller: _controller)
                    : _controller.currentStage.value == 'summary'
                    ? CheckoutSummary(controller: _controller)
                    : Container(),
              )
            : Container(
                height: SizeConfig.screenHeight / 2,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/empty_cart.png',
                      height: 150.0,
                      width: 150.0,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 20.0),
                    const Text(
                      'Your cart is empty',
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
