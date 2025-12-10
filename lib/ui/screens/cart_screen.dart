// ignore_for_file: unused_element, invalid_use_of_protected_member, unnecessary_null_comparison, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/cart_controller.dart';
import 'package:scott_mobile_app/controllers/order_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/cart/cart_blocks.dart';
import 'package:scott_mobile_app/ui/widgets/cart/cart_footer.dart';
import 'package:scott_mobile_app/ui/widgets/cart/cart_summary.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/common_header.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design3.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class CartScreen extends StatelessWidget {
  final _controller = Get.find<CartController>();
  final themeController = Get.find<ThemeController>();
  final _orderSettingController = Get.find<OrderSettingController>();

  @override
  Widget build(BuildContext context) {
    var header = _controller.template.value['layout']['header'];
    return Obx(() {
      var footer = _controller.template.value['layout']['footer'];
      var actionButton = themeController.floatingActionButton(footer);
      var isDesign3 = themeController.bottomBarType.value == 'design3';
      var orderType = _orderSettingController.orderSetting.value.orderType;
      final brightness = Theme.of(context).brightness;
      final hasItems =
          _controller.productList.value != null &&
          _controller.productList.value.isNotEmpty;

      return SafeArea(
        child: Scaffold(
          backgroundColor: brightness == Brightness.dark
              ? Colors.black
              : Color(0xFFF8F9FA),
          body: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  // Modern App Bar with gradient
                  SliverAppBar(
                    automaticallyImplyLeading: false,
                    titleSpacing: 0.0,
                    elevation: 0.0,
                    forceMaterialTransparency: false,
                    surfaceTintColor: themeController.headerStyle(
                      'backgroundColor',
                      header['style']['root']['backgroundColor'],
                    ),
                    backgroundColor: themeController.headerStyle(
                      'backgroundColor',
                      header['style']['root']['backgroundColor'],
                    ),
                    title: CommonHeader(header: header),
                    bottom: PreferredSize(
                      child: Obx(
                        () =>
                            (_controller.isLoading.value ||
                                _controller.isProgress.value)
                            ? Container(
                                height: 3,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.primary.withOpacity(0.3),
                                      AppColors.primary,
                                      AppColors.primary.withOpacity(0.3),
                                    ],
                                    stops: [0.0, 0.5, 1.0],
                                  ),
                                ),
                                child: LinearProgressIndicator(
                                  backgroundColor: Colors.transparent,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.primary.withOpacity(0.0),
                                  ),
                                ),
                              )
                            : SizedBox.shrink(),
                      ),
                      preferredSize: Size.fromHeight(3.0),
                    ),
                    pinned: true,
                  ),

                  if (hasItems) ...[
                    // Summary Section with modern card design
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          decoration: BoxDecoration(
                            color: brightness == Brightness.dark
                                ? Color(0xFF1C1C1E)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: brightness == Brightness.dark
                                    ? Colors.black.withOpacity(0.3)
                                    : Colors.black.withOpacity(0.08),
                                blurRadius: 20,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: CartSummary(
                            price: _controller.totlSummary.value,
                            controller: _controller,
                          ),
                        ),
                      ),
                    ),
                  ],

                  // Cart Items
                  SliverList(
                    delegate: SliverChildListDelegate([
                      _controller.isLoading.value
                          ? SizedBox.shrink()
                          : hasItems
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CartBlocks(controller: _controller),
                                // Add bottom padding to prevent content from being hidden behind checkout button
                                SizedBox(height: 100),
                              ],
                            )
                          : _buildModernEmptyState(context, brightness),
                    ]),
                  ),
                ],
              ),

              // Fixed Checkout Button at Bottom
              if (hasItems)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
                    decoration: BoxDecoration(
                      color: brightness == Brightness.dark
                          ? Colors.black.withOpacity(0.95)
                          : Colors.white.withOpacity(0.95),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: Offset(0, -4),
                        ),
                      ],
                      border: Border(
                        top: BorderSide(
                          color: brightness == Brightness.dark
                              ? Color(0xFF38383A)
                              : Color(0xFFE5E5EA),
                          width: 1,
                        ),
                      ),
                    ),
                    child: _buildModernCheckoutButton(
                      context,
                      orderType ?? '',
                      brightness,
                    ),
                  ),
                ),
            ],
          ),
          floatingActionButtonLocation: isDesign3
              ? FloatingActionButtonLocation.centerDocked
              : null,
          floatingActionButton: (isDesign3 && actionButton != null)
              ? CustomFAB(
                  template: _controller.template.value,
                  actionButton: actionButton,
                )
              : null,
          extendBody:
              themeController.bottomBarType.value == 'design1' &&
              footer['componentId'] == 'footer-navigation',
          bottomNavigationBar: CartFooter(controller: _controller),
        ),
      );
    });
  }

  Widget _buildModernCheckoutButton(
    BuildContext context,
    String orderType,
    Brightness brightness,
  ) {
    final buttonText = orderType == 'enquiry'
        ? "Enquire Now"
        : orderType == 'booking'
        ? "Book Now"
        : "Proceed to Checkout";

    final isBooking = orderType == 'booking';

    return Container(
      height: 58,
      decoration: BoxDecoration(
        gradient: isBooking
            ? LinearGradient(
                colors: [Color(0xFF000000), Color(0xFF2C2C2C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.85)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (isBooking ? Colors.black : AppColors.primary).withOpacity(
              0.35,
            ),
            blurRadius: 16,
            offset: Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            _controller.openCheckoutPage(_controller);
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  orderType == 'enquiry'
                      ? Icons.email_outlined
                      : orderType == 'booking'
                          ? Icons.event_available_outlined
                          : Icons.shopping_bag_outlined,
                  color: isBooking ? AppColors.primary : Colors.white,
                  size: 22,
                ),
                SizedBox(width: 12),
                Text(
                  buttonText,
                  style: TextStyle(
                    color: isBooking ? AppColors.primary : Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: isBooking ? AppColors.primary : Colors.white,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernEmptyState(BuildContext context, Brightness brightness) {
    return Container(
      height: SizeConfig.screenHeight / 1.8,
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Modern empty state illustration
          Container(
            padding: EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: brightness == Brightness.dark
                  ? Color(0xFF1C1C1E)
                  : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 30,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Icon(
              Icons.shopping_cart_outlined,
              size: 120.0,
              color: brightness == Brightness.dark
                  ? Colors.white.withOpacity(0.5)
                  : AppColors.primary.withOpacity(0.5),
            ),
          ),
          SizedBox(height: 32.0),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
              color: brightness == Brightness.dark
                  ? Colors.white
                  : Color(0xFF1C1C1E),
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: 12.0),
          Text(
            'Add items to get started',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w400,
              color: brightness == Brightness.dark
                  ? Colors.white.withOpacity(0.6)
                  : Color(0xFF8E8E93),
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: 32.0),
          Container(
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Get.back();
                },
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  alignment: Alignment.center,
                  child: Text(
                    'Start Shopping',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
