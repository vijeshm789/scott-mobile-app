import 'package:flutter/material.dart';
import 'package:scott_mobile_app/utils/common_helper.dart';

class ProposalHistoryDetail extends StatelessWidget {
  const ProposalHistoryDetail({
    Key? key,
    required this.orderItem,
    required controller,
  }) : _controller = controller,
       super(key: key);
  final orderItem;
  final _controller;

  @override
  Widget build(BuildContext context) {
    final statusText = _controller.getOrderStatus(orderItem.status);
    final statusColor = _getStatusColor(statusText);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            _controller.navigateToOrderDetails(orderItem);
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header: Order ID and Status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Order ID
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.receipt_long_rounded,
                              color: Colors.blue.shade700,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Proposal ID',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                orderItem.bookingNo ?? '',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      // Status Badge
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
                          statusText ?? '',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),
                  Divider(height: 1, color: Colors.grey.shade200),
                  const SizedBox(height: 16),

                  // Order Details
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailItem(
                          icon: Icons.calendar_today_outlined,
                          label: 'Order Date',
                          value: CommonHelper.formateDate(
                            DateTime.fromMillisecondsSinceEpoch(
                              int.parse(orderItem.creationDate),
                            ),
                          ),
                          iconColor: Colors.orange.shade600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDetailItem(
                          icon: Icons.payment_rounded,
                          label: 'Total Amount',
                          value:
                              orderItem.currencySymbol +
                              orderItem.totalPrice
                                  .toStringAsFixed(2)
                                  .toString(),
                          iconColor: Colors.green.shade600,
                          isAmount: true,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // View Details Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          _controller.navigateToOrderDetails(orderItem);
                        },
                        icon: Icon(
                          Icons.arrow_forward_rounded,
                          size: 18,
                          color: Colors.blue.shade700,
                        ),
                        label: Text(
                          'View Details',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
    bool isAmount = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isAmount ? 15 : 13,
                    fontWeight: isAmount ? FontWeight.bold : FontWeight.w600,
                    color: isAmount ? Colors.green.shade700 : Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String? status) {
    if (status == null) return Colors.grey;

    final statusLower = status.toLowerCase();
    if (statusLower.contains('delivered') ||
        statusLower.contains('completed')) {
      return Colors.green.shade600;
    } else if (statusLower.contains('processing') ||
        statusLower.contains('pending')) {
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
