import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class CatalogueScreen extends StatefulWidget {
  const CatalogueScreen({super.key});

  @override
  State<CatalogueScreen> createState() => _CatalogueScreenState();
}

class _CatalogueScreenState extends State<CatalogueScreen> {
  final _formKey = GlobalKey<FormState>();
  final _companyNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _marginValueController = TextEditingController(text: '2000.0');

  bool _displayStock = true;
  bool _displayBankDetails = false;
  bool _useMarginValue = true;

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
        title: Row(
          children: [
            const Icon(Icons.book, color: AppColors.primary),
            const SizedBox(width: 12),
            const Text('Catalogue', style: AppTextStyles.heading3),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // Margin Info
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: AppColors.success),
                  const SizedBox(width: 12),
                  const Text(
                    'Rs.2000.0 Margin Applied',
                    style: AppTextStyles.body1,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 1),

            // Categories Info
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: AppColors.success),
                  const SizedBox(width: 12),
                  const Text('All Categories', style: AppTextStyles.body1),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Form
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      label: 'Your Company Name',
                      controller: _companyNameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter company name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      label: 'Company Description (Non Mandatory)',
                      controller: _descriptionController,
                      maxLines: 3,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Display Options
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                children: [
                  CheckboxListTile(
                    title: const Text(
                      'Display Stock',
                      style: AppTextStyles.body1,
                    ),
                    value: _displayStock,
                    onChanged: (value) {
                      setState(() {
                        _displayStock = value ?? true;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(),
                  CheckboxListTile(
                    title: const Text(
                      'Display Bank Details',
                      style: AppTextStyles.body1,
                    ),
                    value: _displayBankDetails,
                    onChanged: (value) {
                      setState(() {
                        _displayBankDetails = value ?? false;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),

            if (_displayBankDetails) ...[
              const SizedBox(height: 16),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(AppDimensions.padding),
                child: CustomTextField(
                  label: 'Your Full Name',
                  controller: _fullNameController,
                ),
              ),
            ],

            const SizedBox(height: 16),

            // Category Selection
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'All Categories',
                        style: AppTextStyles.heading3,
                      ),
                      TextButton(onPressed: () {}, child: const Text('VIEW')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Center(child: Text('OR', style: AppTextStyles.body2)),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.borderRadius,
                        ),
                      ),
                      contentPadding: const EdgeInsets.all(
                        AppDimensions.padding,
                      ),
                    ),
                    hint: const Text('Select Parent Category'),
                    items: ['Category 1', 'Category 2', 'Category 3']
                        .map(
                          (category) => DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Margin Settings
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Set your Margin', style: AppTextStyles.heading3),
                  const SizedBox(height: 8),
                  const Text(
                    'Product Pricing will be set according to your Margin',
                    style: AppTextStyles.body2,
                  ),
                  const SizedBox(height: 16),
                  CheckboxListTile(
                    title: const Text(
                      'Margin Percentage',
                      style: AppTextStyles.body1,
                    ),
                    value: !_useMarginValue,
                    onChanged: (value) {
                      setState(() {
                        _useMarginValue = !(value ?? false);
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  if (!_useMarginValue) ...[
                    const SizedBox(height: 8),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        suffixText: '%',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadius,
                          ),
                        ),
                        hintText: '00',
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  CheckboxListTile(
                    title: const Text(
                      'Margin Value',
                      style: AppTextStyles.body1,
                    ),
                    value: _useMarginValue,
                    onChanged: (value) {
                      setState(() {
                        _useMarginValue = value ?? true;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  if (_useMarginValue) ...[
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _marginValueController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        prefixText: '₹  ',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadius,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Next Button
            Padding(
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: CustomButton(
                text: 'Next',
                width: double.infinity,
                onPressed: _saveCatalogue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveCatalogue() {
    if (_formKey.currentState!.validate()) {
      // final catalogueController = Get.find<CatalogueController>();
      // catalogueController.createCatalogue(...);

      Get.snackbar('Success', 'Catalogue settings saved');
      Get.back();
    }
  }

  @override
  void dispose() {
    _companyNameController.dispose();
    _descriptionController.dispose();
    _fullNameController.dispose();
    _marginValueController.dispose();
    super.dispose();
  }
}
