// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:scott_mobile_app/models/order_model.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({Key? key, required this.price}) : super(key: key);
  final OrderPriceVM price;
  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        // Header with icon
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.receipt_long_outlined,
                color: Colors.purple.shade700,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "Order Summary",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: brightness == Brightness.dark
                    ? Colors.white
                    : AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Summary card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: brightness == Brightness.dark
                ? Colors.grey.shade900
                : Colors.white,
            border: Border.all(
              color: brightness == Brightness.dark
                  ? Colors.grey.shade700
                  : Colors.grey.shade200,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: brightness == Brightness.dark
                    ? Colors.black.withValues(alpha: 0.2)
                    : Colors.grey.withValues(alpha: 0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              // Subtotal
              if (price.subTotalPrice != null && price.subTotalPrice! > 0)
                _buildSummaryRow(
                  context,
                  icon: Icons.shopping_cart_outlined,
                  iconColor: Colors.blue.shade600,
                  label: "Subtotal",
                  value: price.currencySymbol.toString() +
                      price.subTotalPrice!.toStringAsFixed(2),
                ),

              // Discount
              if (price.discount != null && price.discount! > 0) ...[
                const SizedBox(height: 12),
                _buildSummaryRow(
                  context,
                  icon: Icons.local_offer_outlined,
                  iconColor: Colors.green.shade600,
                  label: "Discount",
                  value: "- ${price.currencySymbol.toString()}${price.discount!.toStringAsFixed(2)}",
                  valueColor: Colors.green.shade700,
                ),
              ],

              // Taxes
              if (price.totalGstPrice != null && price.totalGstPrice! > 0) ...[
                const SizedBox(height: 12),
                _buildSummaryRow(
                  context,
                  icon: Icons.account_balance_outlined,
                  iconColor: Colors.orange.shade600,
                  label: "Taxes",
                  value: price.currencySymbol.toString() +
                      price.totalGstPrice!.toStringAsFixed(2),
                ),
              ],

              // Divider before total
              if (price.totalPrice != null) ...[
                const SizedBox(height: 16),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: brightness == Brightness.dark
                      ? Colors.grey.shade700
                      : Colors.grey.shade300,
                ),
                const SizedBox(height: 16),

                // Total
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: brightness == Brightness.dark
                        ? Colors.grey.shade800
                        : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: brightness == Brightness.dark
                          ? Colors.grey.shade600
                          : Colors.grey.shade200,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.payments_outlined,
                            color: Colors.purple.shade600,
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "Total",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: brightness == Brightness.dark
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        price.currencySymbol.toString() +
                            price.totalPrice!.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Refunded
              if (price.refundedPrice != null && price.refundedPrice! > 0) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.red.shade200,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.refresh,
                        color: Colors.red.shade600,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Refunded",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.red.shade900,
                          ),
                        ),
                      ),
                      Text(
                        "- ${price.currencySymbol.toString()}${price.refundedPrice!.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    final brightness = Theme.of(context).brightness;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: iconColor,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: brightness == Brightness.dark
                    ? Colors.white70
                    : Colors.grey.shade700,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: valueColor ??
                  (brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
