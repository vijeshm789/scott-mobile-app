// ignore_for_file: invalid_use_of_protected_member, deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/config/config.dart';
import 'package:scott_mobile_app/controllers/registration_controller.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/image_placeholder.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class UserTypeBody extends StatelessWidget {
  const UserTypeBody({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final RegistrationController _controller;
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          // Error Message
          if (_controller.isError.value)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(
                  AppDimensions.borderRadiusLarge,
                ),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: AppColors.primary, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Please select a user type to continue',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // User Type Cards
          for (var element in _controller.allForms.value)
            GestureDetector(
              onTap: () {
                _controller.isError.value = false;
                _controller.userType.value = element.userTypeId;
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  gradient: _controller.userType.value == element.userTypeId
                      ? LinearGradient(
                          colors: [
                            AppColors.primary.withOpacity(0.08),
                            AppColors.primary.withOpacity(0.03),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: _controller.userType.value != element.userTypeId
                      ? Colors.white
                      : null,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.borderRadiusLarge,
                  ),
                  border: Border.all(
                    color: _controller.userType.value == element.userTypeId
                        ? AppColors.primary
                        : AppColors.divider,
                    width: _controller.userType.value == element.userTypeId
                        ? 2.5
                        : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _controller.userType.value == element.userTypeId
                          ? AppColors.primary.withOpacity(0.15)
                          : Colors.black.withOpacity(0.03),
                      blurRadius:
                          _controller.userType.value == element.userTypeId
                          ? 12
                          : 4,
                      offset: const Offset(0, 3),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Content
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              // Image Section
                              if (element.userTypeBanner != null &&
                                  element.userTypeBanner.imageName != null)
                                Container(
                                  width: 90,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                      AppDimensions.borderRadiusLarge,
                                    ),
                                    border: Border.all(
                                      color:
                                          _controller.userType.value ==
                                              element.userTypeId
                                          ? AppColors.primary.withOpacity(0.3)
                                          : AppColors.divider.withOpacity(0.5),
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                      AppDimensions.borderRadiusLarge - 2,
                                    ),
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          "$rietailImageUrl${element.userTypeBanner.imageId}/${element.userTypeBanner.imageName}",
                                      placeholder: (context, url) =>
                                          ImagePlaceholder(),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                              const SizedBox(width: 16),

                              // Text Section
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (element.name != null)
                                      Text(
                                        element.name,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color:
                                              _controller.userType.value ==
                                                  element.userTypeId
                                              ? AppColors.primary
                                              : AppColors.textPrimary,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                                    if (element.description != null &&
                                        element.description.isNotEmpty) ...[
                                      const SizedBox(height: 8),
                                      Text(
                                        element.description,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: AppColors.textSecondary,
                                          height: 1.4,
                                        ),
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Selection Indicator
                    if (_controller.userType.value == element.userTypeId)
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  String getUserType(type) {
    if (type == 'individual-buyer')
      return "Individual Buyer";
    else if (type == 'distributor')
      return "Distributor";
    else if (type == 'wholesaler')
      return "Wholesaler";
    else if (type == 'retailer')
      return "Retailer";
    else
      return "";
  }
}
