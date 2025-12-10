// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/checkout_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class CheckoutPaymentOption extends StatelessWidget {
  const CheckoutPaymentOption({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final CheckoutController _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Payment",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300, width: 1.5),
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.only(top: 10),
            child: ListView(
              padding: const EdgeInsets.all(0),
              shrinkWrap: true,
              children: <Widget>[
                RadioListTile(
                  contentPadding: EdgeInsets.zero,
                  selectedTileColor: AppColors.primary.withOpacity(0.1),
                  selected: _controller.paymentMode.value == 'online',
                  activeColor: AppColors.primary,
                  title: const Text(
                    'Online Payment',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  value: 'online',
                  groupValue: _controller.paymentMode.value,
                  onChanged: (value) {
                    _controller.changePaymentMode('online');
                  },
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey.shade300,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                RadioListTile(
                  contentPadding: EdgeInsets.zero,
                  selectedTileColor: AppColors.primary.withOpacity(0.1),
                  selected: _controller.paymentMode.value == 'cash-on-delivery',
                  activeColor: AppColors.primary,
                  title: const Text(
                    'Cash on Delivery',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  value: 'cash-on-delivery',
                  groupValue: _controller.paymentMode.value,
                  onChanged: (value) {
                    _controller.changePaymentMode('cash-on-delivery');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
