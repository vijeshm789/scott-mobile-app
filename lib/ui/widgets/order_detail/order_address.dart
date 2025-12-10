// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:scott_mobile_app/models/order_model.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class OrderAddress extends StatelessWidget {
  const OrderAddress({Key? key, required this.address, required this.title})
    : super(key: key);
  final title;
  final OrderAddressVM address;
  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final bool isShipping = title.toString().toLowerCase().contains('shipping');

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
                color: isShipping
                    ? Colors.blue.shade50
                    : Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isShipping
                    ? Icons.local_shipping_outlined
                    : Icons.receipt_long_outlined,
                color: isShipping
                    ? Colors.blue.shade700
                    : Colors.green.shade700,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              title,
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

        // Address card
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
              // Contact Name
              if (address.contactName != null &&
                  address.contactName!.isNotEmpty) ...[
                _buildAddressRow(
                  context,
                  icon: Icons.person_outline,
                  iconColor: Colors.blue.shade600,
                  text: address.contactName.toString(),
                  isBold: true,
                ),
                const SizedBox(height: 12),
                Divider(
                  height: 1,
                  color: brightness == Brightness.dark
                      ? Colors.grey.shade700
                      : Colors.grey.shade200,
                ),
                const SizedBox(height: 12),
              ],

              // Address
              if (address.address != null && address.address!.isNotEmpty)
                _buildAddressRow(
                  context,
                  icon: Icons.home_outlined,
                  iconColor: Colors.green.shade600,
                  text: address.address.toString(),
                ),

              // Landmark
              if (address.landmark != null && address.landmark!.isNotEmpty)
                _buildAddressRow(
                  context,
                  icon: Icons.location_city_outlined,
                  iconColor: Colors.orange.shade600,
                  text: address.landmark.toString(),
                ),

              // City, State, Pincode
              _buildAddressRow(
                context,
                icon: Icons.location_on_outlined,
                iconColor: Colors.purple.shade600,
                text: '${address.city}, ${address.state} ${address.pinCode}',
              ),

              // Country
              _buildAddressRow(
                context,
                icon: Icons.flag_outlined,
                iconColor: Colors.red.shade600,
                text: '${address.country}',
              ),

              // Mobile Number
              if (address.mobileNumber != null &&
                  address.mobileNumber!.isNotEmpty)
                _buildAddressRow(
                  context,
                  icon: Icons.phone_outlined,
                  iconColor: Colors.teal.shade600,
                  text: address.mobileNumber.toString(),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAddressRow(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String text,
    bool isBold = false,
  }) {
    final brightness = Theme.of(context).brightness;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18,
            color: iconColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: isBold ? 15 : 14,
                fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
                color: brightness == Brightness.dark
                    ? Colors.white
                    : AppColors.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
