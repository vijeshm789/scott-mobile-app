// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/cart_controller.dart';
import 'package:scott_mobile_app/controllers/order_setting_controller.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/models/cart_model.dart';
import 'package:scott_mobile_app/ui/widgets/cart/cart_address_design1.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class CartSummary extends StatelessWidget {
  CartSummary({Key? key, required this.price, required this.controller})
    : super(key: key);
  CartProductPriceSummary price;
  final productSettingController = Get.find<ProductSettingController>();
  final CartController controller;
  final orderSettingController = Get.find<OrderSettingController>();

  @override
  Widget build(BuildContext context) {
    print(controller.userProfile.value.userType);
    final productSetting = productSettingController.productSetting.value;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    return Obx(() {
      return Container(
        decoration: BoxDecoration(
          color: isDark ? Color(0xFF1C1C1E) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? Color(0xFF38383A) : Color(0xFFE5E5EA),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with gradient accent
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [Color(0xFF2C2C2E), Color(0xFF1C1C1E)]
                      : [Color(0xFFFAFAFA), Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      CupertinoIcons.cart_fill,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Order Summary",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : Color(0xFF1C1C1E),
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    isDark ? Color(0xFF38383A) : Color(0xFFE5E5EA),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            // Summary Items
            if (productSetting.cartSummaryType == 'quantity-summary') ...[
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: _buildSummaryRow(
                  label: "Total Quantity",
                  value: "${price.totalCartQuantity} Pieces",
                  isTotal: true,
                  isDark: isDark,
                ),
              ),
            ] else ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: _buildSummaryRow(
                  label: "Subtotal (${price.totalCartQuantity} items)",
                  value:
                      "${price.currencySymbol}${price.subTotal!.toStringAsFixed(2)}",
                  isDark: isDark,
                ),
              ),

              if (price.discount != null && price.discount! > 0)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: _buildSummaryRow(
                    label: "Discount",
                    value:
                        "-${price.currencySymbol}${price.discount!.toStringAsFixed(2)}",
                    isDiscount: true,
                    isDark: isDark,
                  ),
                ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        isDark ? Color(0xFF38383A) : Color(0xFFE5E5EA),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withOpacity(0.08),
                        AppColors.primary.withOpacity(0.03),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: _buildSummaryRow(
                    label: "Total",
                    value:
                        "${price.currencySymbol}${price.total!.toStringAsFixed(2)}",
                    isTotal: true,
                    isDark: isDark,
                  ),
                ),
              ),
            ],

            // Download Buttons
            if (controller.isDownloadQuotation.value ||
                controller.isInvoiceDownload.value) ...[
              Container(
                height: 1,
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      isDark ? Color(0xFF38383A) : Color(0xFFE5E5EA),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    if (controller.isDownloadQuotation.value) ...[
                      _buildDownloadButton(
                        context: context,
                        onPressed: () => controller.downloadQuotation(),
                        label: controller.quotationDownloadText.value.isNotEmpty
                            ? controller.quotationDownloadText.value
                            : "Download Quotation",
                        icon: CupertinoIcons.arrow_down_doc,
                        isDark: isDark,
                      ),
                      if (controller.isInvoiceDownload.value)
                        SizedBox(height: 12),
                    ],
                    if (controller.isInvoiceDownload.value) ...[
                      _buildDownloadButton(
                        context: context,
                        onPressed: () => _showInvoiceDownload(context),
                        label: controller.invoiceDownloadText.value.isNotEmpty
                            ? controller.invoiceDownloadText.value
                            : "Download Invoice",
                        icon: CupertinoIcons.doc,
                        isDark: isDark,
                      ),
                    ],
                  ],
                ),
              ),
            ],

            // Request for Proposal Button
            if (orderSettingController.orderSetting.value.isProposal == true &&
                orderSettingController.orderSetting.value.userType != null &&
                controller.userProfile.value.userType != null &&
                orderSettingController.orderSetting.value.userType!.contains(
                  controller.userProfile.value.userType,
                )) ...[
              Container(
                height: 1,
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      isDark ? Color(0xFF38383A) : Color(0xFFE5E5EA),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: _buildDownloadButton(
                  context: context,
                  onPressed: () => _showProposalRequest(context),
                  label: "Request for Proposal",
                  icon: CupertinoIcons.doc_text,
                  isDark: isDark,
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  Future<void> _showInvoiceDownload(BuildContext context) async {
    await controller.getAddress();
    if (!context.mounted) return;
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: CupertinoColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CartAddressDesign1(type: 'invoice', controller: controller),
          ),
        );
      },
    );
  }

  Future<void> _showProposalRequest(BuildContext context) async {
    await controller.getAddress();
    if (!context.mounted) return;
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: CupertinoColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CartAddressDesign1(type: 'proposal', controller: controller),
          ),
        );
      },
    );
  }

  Widget _buildSummaryRow({
    required String label,
    required String value,
    bool isTotal = false,
    bool isDiscount = false,
    required bool isDark,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 17 : 15,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            color: isTotal
                ? (isDark ? Colors.white : Color(0xFF1C1C1E))
                : (isDark ? Colors.white70 : Color(0xFF3C3C43)),
            letterSpacing: isTotal ? -0.3 : 0,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 22 : 15,
            fontWeight: isTotal ? FontWeight.w800 : FontWeight.w600,
            color: isDiscount
                ? CupertinoColors.systemGreen
                : isTotal
                ? AppColors.primary
                : (isDark ? Colors.white : Color(0xFF1C1C1E)),
            letterSpacing: isTotal ? -0.8 : 0,
          ),
        ),
      ],
    );
  }

  Widget _buildDownloadButton({
    required BuildContext context,
    required VoidCallback onPressed,
    required String label,
    required IconData icon,
    required bool isDark,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [Color(0xFF2C2C2E), Color(0xFF1C1C1E)]
                  : [Color(0xFFF2F2F7), Color(0xFFE5E5EA)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark
                  ? Color(0xFF38383A)
                  : AppColors.primary.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: AppColors.primary),
              ),
              SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
