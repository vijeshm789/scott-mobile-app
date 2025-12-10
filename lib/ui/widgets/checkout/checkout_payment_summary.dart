import 'package:flutter/material.dart';
import 'package:scott_mobile_app/models/checkout_model.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class CheckoutPaymentSummary extends StatelessWidget {
  const CheckoutPaymentSummary({Key? key, required this.orderSummary})
      : super(key: key);

  final CheckoutPriceSummaryVM orderSummary;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Section
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.receipt_long_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Payment Summary",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Review your order details",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Price Breakdown Card
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.grey.shade200,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade100,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Price Details Section
              Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Subtotal
                    _buildPriceRow(
                      icon: Icons.shopping_cart_outlined,
                      label: "Price (${orderSummary.totalCartQuantity} Pieces)",
                      value:
                          "${orderSummary.currencySymbol}${orderSummary.subTotal!.toStringAsFixed(2)}",
                      iconColor: Colors.blue.shade400,
                      isRegular: true,
                    ),

                    // Discount
                    if (orderSummary.discount != null &&
                        orderSummary.discount! > 0) ...[
                      const SizedBox(height: 16),
                      _buildPriceRow(
                        icon: Icons.local_offer_rounded,
                        label: "Discount",
                        value:
                            "- ${orderSummary.currencySymbol}${orderSummary.discount!.toStringAsFixed(2)}",
                        iconColor: Colors.green.shade400,
                        valueColor: Colors.green.shade700,
                        isRegular: true,
                      ),
                    ],

                    // Individual Taxes
                    if (orderSummary.taxes != null &&
                        orderSummary.taxes!.isNotEmpty)
                      for (var element in orderSummary.taxes!) ...[
                        const SizedBox(height: 16),
                        _buildPriceRow(
                          icon: Icons.account_balance_outlined,
                          label: element.labelName ?? "Tax",
                          value:
                              "${orderSummary.currencySymbol}${element.amount!.toStringAsFixed(2)}",
                          iconColor: Colors.orange.shade400,
                          isRegular: true,
                        ),
                      ],

                    // Total Tax
                    if (orderSummary.totalTax != null &&
                        orderSummary.totalTax! > 0 &&
                        (orderSummary.taxes == null ||
                            orderSummary.taxes!.isEmpty)) ...[
                      const SizedBox(height: 16),
                      _buildPriceRow(
                        icon: Icons.account_balance_outlined,
                        label: "Tax",
                        value:
                            "${orderSummary.currencySymbol}${orderSummary.totalTax!.toStringAsFixed(2)}",
                        iconColor: Colors.orange.shade400,
                        isRegular: true,
                      ),
                    ],
                  ],
                ),
              ),

              // Divider
              Divider(height: 1, color: Colors.grey.shade200, thickness: 1.5),

              // Total Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary.withValues(alpha: 0.05),
                      AppColors.primary.withValues(alpha: 0.1),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.payments_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Total Amount",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Colors.black87,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "${orderSummary.currencySymbol}${orderSummary.total!.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primary,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Savings Badge (if discount exists)
        if (orderSummary.discount != null && orderSummary.discount! > 0) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.green.shade50,
                  Colors.green.shade100,
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.green.shade300,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.green.shade400,
                        Colors.green.shade600,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.celebration_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "You're saving!",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.green.shade900,
                        ),
                      ),
                      Text(
                        "Total savings: ${orderSummary.currencySymbol}${orderSummary.discount!.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPriceRow({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
    Color? valueColor,
    bool isRegular = false,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isRegular ? 15 : 18,
            fontWeight: isRegular ? FontWeight.w700 : FontWeight.w800,
            color: valueColor ?? Colors.grey.shade900,
          ),
        ),
      ],
    );
  }
}
