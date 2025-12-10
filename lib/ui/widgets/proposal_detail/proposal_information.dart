import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:scott_mobile_app/models/proposal_model.dart';
import 'package:scott_mobile_app/utils/common_helper.dart';
import 'package:url_launcher/url_launcher.dart';

class ProposalInformation extends StatelessWidget {
  const ProposalInformation({
    Key? key,
    required this.orderDetail,
  }) : super(key: key);

  final ProposalDetailVM orderDetail;
  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final status = toBeginningOfSentenceCase(
      orderDetail.status.toString(),
    ).toString();
    final statusColor = _getStatusColor(orderDetail.status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with icon
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.info_outlined,
                color: Colors.blue.shade700,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "Proposal Information",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Information card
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
            children: [
              // Order Date
              _buildInfoRow(
                context,
                icon: Icons.calendar_today_outlined,
                iconColor: Colors.orange.shade600,
                label: "Proposal Date",
                value: CommonHelper.converToDateByType(
                  orderDetail.creationDate,
                ),
              ),

              // Order No
              if (orderDetail.bookingNo != null) ...[
                const SizedBox(height: 14),
                _buildInfoRow(
                  context,
                  icon: Icons.receipt_long_outlined,
                  iconColor: Colors.blue.shade600,
                  label: "Proposal No",
                  value: orderDetail.bookingNo.toString(),
                ),
              ],

              // Status with badge
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(
                    Icons.local_shipping_outlined,
                    size: 18,
                    color: Colors.purple.shade600,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Status",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: brightness == Brightness.dark
                            ? Colors.white70
                            : Colors.grey.shade700,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: statusColor.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),

              // Total
              if (orderDetail.price != null) ...[
                const SizedBox(height: 14),
                _buildInfoRow(
                  context,
                  icon: Icons.payments_outlined,
                  iconColor: Colors.green.shade600,
                  label: "Total",
                  value:
                      orderDetail.price!.currencySymbol.toString() +
                      orderDetail.price!.totalPrice!.toStringAsFixed(2),
                  isAmount: true,
                ),
              ],

              // Download Buttons
              if (orderDetail.file != null &&
                  (orderDetail.file!.quotationUrl != null ||
                      orderDetail.file!.invoiceUrl != null)) ...[
                const SizedBox(height: 20),
                Divider(
                  height: 1,
                  color: brightness == Brightness.dark
                      ? Colors.grey.shade700
                      : Colors.grey.shade300,
                ),
                const SizedBox(height: 16),

                // Download Quotation Button
                if (orderDetail.file!.quotationUrl != null) ...[
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        foregroundColor: Colors.blue.shade600,
                        side: BorderSide(color: Colors.blue.shade300, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final url = orderDetail.file!.quotationUrl!;
                        final uri = Uri.parse(url);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication,
                          );
                        }
                      },
                      icon: const Icon(Icons.download_outlined, size: 20),
                      label: const Text(
                        'Download Quotation',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Download Invoice Button
                if (orderDetail.file!.invoiceUrl != null) ...[
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        foregroundColor: Colors.green.shade600,
                        side: BorderSide(color: Colors.green.shade300, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final url = orderDetail.file!.invoiceUrl!;
                        final uri = Uri.parse(url);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication,
                          );
                        }
                      },
                      icon: const Icon(Icons.download_outlined, size: 20),
                      label: const Text(
                        'Download Invoice',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    bool isAmount = false,
  }) {
    final brightness = Theme.of(context).brightness;

    return Row(
      children: [
        Icon(icon, size: 18, color: iconColor),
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
            fontSize: isAmount ? 16 : 15,
            fontWeight: isAmount ? FontWeight.bold : FontWeight.w600,
            color: isAmount
                ? Colors.green.shade700
                : (brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black87),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String? status) {
    if (status == null) return Colors.grey;

    final statusLower = status.toLowerCase();
    if (statusLower.contains('delivered') ||
        statusLower.contains('completed')) {
      return Colors.green.shade600;
    } else if (statusLower.contains('processing') ||
        statusLower.contains('pending') ||
        statusLower.contains('created') ||
        statusLower.contains('packed')) {
      return Colors.orange.shade600;
    } else if (statusLower.contains('cancelled') ||
        statusLower.contains('failed')) {
      return Colors.red.shade600;
    } else if (statusLower.contains('shipped') ||
        statusLower.contains('transit')) {
      return Colors.blue.shade600;
    }
    return Colors.grey.shade600;
  }
}
