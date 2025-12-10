// ignore_for_file: prefer_final_fields

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';

class ProductCatalogScreen extends StatefulWidget {
  const ProductCatalogScreen({super.key});

  @override
  State<ProductCatalogScreen> createState() => _ProductCatalogScreenState();
}

class _ProductCatalogScreenState extends State<ProductCatalogScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'BAGS';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search products...',
            border: InputBorder.none,
            hintStyle: AppTextStyles.body2,
          ),
          onChanged: (value) {
            // final controller = Get.find<ProductController>();
            // controller.filterProducts(value);
          },
        ),
      ),
      body: Column(
        children: [
          // Category Header
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(AppDimensions.padding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_selectedCategory, style: AppTextStyles.heading3),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Collection Header
          Container(
            color: const Color(0xFFE3F2FD),
            padding: const EdgeInsets.all(AppDimensions.padding),
            child: Row(
              children: [
                Checkbox(value: false, onChanged: (value) {}),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'VIBELINE COLLECTION-',
                    style: AppTextStyles.body1,
                  ),
                ),
                IconButton(icon: const Icon(Icons.share), onPressed: () {}),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Products Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(AppDimensions.padding),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: 2,
              itemBuilder: (context, index) {
                // final product = products[index];
                return _buildProductCard(index);
              },
            ),
          ),

          // Share Products Button
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(AppDimensions.padding),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share, color: Colors.white),
              label: const Text('Share Products'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.borderRadius,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(int index) {
    // Mock product data for demonstration
    final mockProducts = [
      {
        'name': 'VIBE-FLUX-GR',
        'designNo': 'DN-31049',
        'mrp': 1999.0,
        'stock': 830,
        'color': 'DARK GREY',
      },
      {
        'name': 'VIBE-FLUX-BL',
        'designNo': 'DN-31049',
        'mrp': 1999.0,
        'stock': 277,
        'color': 'BLACK',
      },
    ];

    final product = mockProducts[index % mockProducts.length];

    return Card(
      elevation: AppDimensions.elevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
      ),
      child: InkWell(
        onTap: () {
          Get.toNamed('/product-details');
        },
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppDimensions.borderRadius),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.shopping_bag,
                  size: 50,
                  color: Colors.grey[400],
                ),
              ),
            ),

            // Stock Badge
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingSmall),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(
                    AppDimensions.borderRadiusSmall,
                  ),
                ),
                child: Text(
                  'STOCK ${product['stock']}',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Product Details
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingSmall,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'] as String,
                    style: AppTextStyles.body1.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['designNo'] as String,
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'MRP Rs.${product['mrp']}',
                    style: AppTextStyles.body2.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['color'] as String,
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
