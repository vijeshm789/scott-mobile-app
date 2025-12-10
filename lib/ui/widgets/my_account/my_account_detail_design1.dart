// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/account_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class MyAccountDetailDesign1 extends StatelessWidget {
  MyAccountDetailDesign1({Key? key, required controller, required this.design})
    : _controller = controller,
      super(key: key);
  final design;
  final AccountController _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    final user = _controller.userProfile.value;
    final String initials =
        (user.firstName != null && user.firstName!.length >= 2)
        ? user.firstName!.substring(0, 2).toUpperCase()
        : (user.firstName != null && user.firstName!.isNotEmpty)
        ? user.firstName!.substring(0, 1).toUpperCase()
        : '!';

    return Container(
      margin: const EdgeInsets.only(top: 10),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: brightness == Brightness.dark
            ? LinearGradient(
                colors: [Colors.grey.shade800, Colors.grey.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : LinearGradient(
                colors: [
                  themeController.defaultStyle(
                    'backgroundColor',
                    design['style']['backgroundColor'],
                  ),
                  themeController
                      .defaultStyle(
                        'backgroundColor',
                        design['style']['backgroundColor'],
                      )
                      .withValues(alpha: 0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: brightness == Brightness.dark
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.grey.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -20,
            right: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.white.withValues(alpha: 0.3),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -30,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.03)
                    : Colors.white.withValues(alpha: 0.2),
              ),
            ),
          ),

          // Main content
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: getProportionateScreenWidth(20),
              vertical: getProportionateScreenWidth(24),
            ),
            child: Row(
              children: [
                // Avatar with gradient border
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: brightness == Brightness.dark
                          ? [Colors.blue.shade300, Colors.purple.shade300]
                          : [Colors.blue.shade400, Colors.purple.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: brightness == Brightness.dark
                            ? Colors.blue.withValues(alpha: 0.3)
                            : Colors.blue.withValues(alpha: 0.2),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: brightness == Brightness.dark
                        ? Colors.grey.shade800
                        : Colors.white,
                    child: Text(
                      initials,
                      style: TextStyle(
                        color: brightness == Brightness.dark
                            ? Colors.white
                            : Colors.blue.shade700,
                        fontSize: getProportionateScreenWidth(26),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: getProportionateScreenWidth(16)),

                // User info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (user.firstName != null &&
                          user.firstName!.isNotEmpty) ...[
                        Text(
                          'Hello,',
                          style: TextStyle(
                            color: brightness == Brightness.dark
                                ? Colors.white70
                                : themeController
                                      .defaultStyle(
                                        'color',
                                        design['style']['color'],
                                      )
                                      .withValues(alpha: 0.7),
                            fontSize: getProportionateScreenWidth(14),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: getProportionateScreenHeight(2)),
                        Text(
                          user.firstName!,
                          style: TextStyle(
                            color: brightness == Brightness.dark
                                ? Colors.white
                                : themeController.defaultStyle(
                                    'color',
                                    design['style']['color'],
                                  ),
                            fontSize: getProportionateScreenWidth(22),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      SizedBox(height: getProportionateScreenHeight(6)),
                      Row(
                        children: [
                          Icon(
                            Icons.email_outlined,
                            size: getProportionateScreenWidth(14),
                            color: brightness == Brightness.dark
                                ? Colors.white60
                                : themeController
                                      .defaultStyle(
                                        'color',
                                        design['style']['color'],
                                      )
                                      .withValues(alpha: 0.6),
                          ),
                          SizedBox(width: getProportionateScreenWidth(6)),
                          Expanded(
                            child: Text(
                              user.emailId ?? '',
                              style: TextStyle(
                                color: brightness == Brightness.dark
                                    ? Colors.white70
                                    : themeController
                                          .defaultStyle(
                                            'color',
                                            design['style']['color'],
                                          )
                                          .withValues(alpha: 0.8),
                                fontSize: getProportionateScreenWidth(13),
                                fontWeight: FontWeight.w400,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
