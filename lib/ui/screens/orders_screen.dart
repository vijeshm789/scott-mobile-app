import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import 'package:url_launcher/url_launcher.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _showCompleted = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.shield, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            const Text('KOMAL UNIFO...', style: AppTextStyles.heading3),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat_outlined),
            onPressed: () {
              _launchWhatsApp();
            },
          ),
          IconButton(
            icon: const Icon(Icons.phone_outlined),
            onPressed: () {
              _makePhoneCall();
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              _showProfileSheet();
            },
          ),
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Order Stats
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(AppDimensions.padding),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Completed Orders',
                    '8.0',
                    AppColors.primary,
                    true,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Pending Orders',
                    '00',
                    Colors.white,
                    false,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Orders Header with Filter
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(AppDimensions.padding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Orders (8)', style: AppTextStyles.heading3),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Tabs
          Container(
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _showCompleted = false;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: !_showCompleted
                                ? AppColors.primary
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        'Pending (0)',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body1.copyWith(
                          color: !_showCompleted
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          fontWeight: !_showCompleted
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _showCompleted = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _showCompleted
                                ? AppColors.primary
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        'Completed (8)',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body1.copyWith(
                          color: _showCompleted
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          fontWeight: _showCompleted
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filter Chips
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.padding,
              vertical: AppDimensions.paddingSmall,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All (8)', true),
                  const SizedBox(width: 8),
                  _buildFilterChip('Custom', false),
                  const SizedBox(width: 8),
                  _buildFilterChip('ReadyMade', false),
                ],
              ),
            ),
          ),

          // Orders List
          Expanded(
            child: _showCompleted
                ? _buildCompletedOrders()
                : _buildEmptyPendingOrders(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/create-order');
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    bool isSelected,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.body2.copyWith(
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTextStyles.heading1.copyWith(
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.black : AppColors.divider,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.body2.copyWith(
          color: isSelected ? Colors.white : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildCompletedOrders() {
    // Mock data for demonstration
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        // Sample order cards would go here
        // OrderCard(order: order, onTap: () => Get.toNamed('/order-details', arguments: order)),
        const Center(
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.paddingLarge),
            child: Text('No completed orders yet', style: AppTextStyles.body2),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyPendingOrders() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/empty_basket.png',
            width: 200,
            height: 200,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.shopping_basket_outlined,
                size: 100,
                color: AppColors.textSecondary,
              );
            },
          ),
          const SizedBox(height: 16),
          const Text(
            'All Pending orders will show up here',
            style: AppTextStyles.body2,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _launchWhatsApp() async {
    final uri = Uri.parse('https://wa.me/919880000008');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _makePhoneCall() async {
    final uri = Uri.parse('tel:+919880000008');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _showProfileSheet() {
    Get.toNamed('/profile');
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
