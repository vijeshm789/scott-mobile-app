// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductAddToCartDesign1 extends StatelessWidget {
  const ProductAddToCartDesign1({
    Key? key,
    required controller,
    required this.design,
  }) : _controller = controller,
       super(key: key);

  final design;
  final _controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox(
                height: 42,
                child: ElevatedButton.icon(
                  onPressed: () {
                    _controller.productAddToCart(context, _controller);
                  },
                  icon: const Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.black,
                    size: 18,
                  ),
                  label: Text(
                    (design['source'] != null &&
                            design['source']['buttonName'] != null)
                        ? design['source']['buttonName']
                        : _controller.toBagButtonText.value,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    elevation: 0,
                    backgroundColor: AppColors.primary.withOpacity(0.5),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
