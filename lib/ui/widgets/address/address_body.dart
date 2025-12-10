import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/address_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class AddressBody extends StatelessWidget {
  const AddressBody({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final AddressController _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isAdding = _controller.isEditing['new'] ?? false;
      bool isEditing = _controller.profileData.any(
        (address) => _controller.isEditing[address.sId] ?? false,
      );

      if (isAdding || isEditing) {
        var addressBeingEdited = isAdding
            ? null
            : _controller.profileData.firstWhere(
                (address) => _controller.isEditing[address.sId] ?? false,
                orElse: () => null,
              );
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: _buildForm(addressBeingEdited),
        );
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add Address Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  _controller.setEditing('new', true);
                },
                icon: const Icon(Icons.add_location_alt_rounded, size: 22),
                label: const Text(
                  'Add New Address',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Address Cards
            if (_controller.profileData.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(40.0),
                  child: Column(
                    children: [
                      Icon(
                        Icons.location_off_outlined,
                        size: 64,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No addresses yet',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Add your first address to continue',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ..._controller.profileData.map((address) {
                return _buildInfoBox(address);
              }),
          ],
        ),
      );
    });
  }

  Widget _buildForm(address) {
    final id = address?.sId ?? 'new';
    final formKey = _controller.formKeys[id] ?? GlobalKey<FormState>();
    _controller.formKeys[id] = formKey;

    return Container(
      margin: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          autovalidateMode: _controller.validationState[id] == true
              ? AutovalidateMode.always
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Form Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      id == 'new' ? Icons.add_location_alt : Icons.edit_location_alt,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    id == 'new' ? 'Add New Address' : 'Edit Address',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(height: 1),
              const SizedBox(height: 20),

              // Form Fields
              _buildTextField(
                'Contact Name',
                _controller.contactNameController,
                isRequired: true,
                icon: Icons.person_outline,
              ),
              _buildTextField(
                'Email Id',
                _controller.emailController,
                isEmail: true,
                isRequired: true,
                icon: Icons.email_outlined,
              ),
              _buildTextField(
                'Mobile Number',
                _controller.mobileController,
                isPhoneNumber: true,
                isRequired: true,
                icon: Icons.phone_outlined,
              ),
              _buildTextField(
                'Address',
                _controller.addressController,
                isRequired: true,
                icon: Icons.home_outlined,
                maxLines: 2,
              ),
              _buildTextField(
                'Landmark',
                _controller.landmarkController,
                icon: Icons.location_searching,
              ),
              _buildPincodeField(
                'Pincode',
                _controller.pinCodeController,
                id,
              ),
              _buildTextField(
                'City',
                _controller.cityController,
                isRequired: true,
                icon: Icons.location_city_outlined,
              ),
              _buildTextField(
                'State',
                _controller.stateController,
                isEnabled: false,
                icon: Icons.map_outlined,
              ),
              _buildTextField(
                'Country',
                _controller.countryController,
                isEnabled: false,
                icon: Icons.public,
              ),

              const SizedBox(height: 12),

              // Checkboxes
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    CheckboxListTile(
                      title: const Text(
                        "Billing Address",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: const Text(
                        "Use this address for billing",
                        style: TextStyle(fontSize: 12),
                      ),
                      secondary: Icon(
                        Icons.receipt_long_outlined,
                        color: AppColors.primary,
                      ),
                      activeColor: AppColors.primary,
                      value: _controller.billingAddress[id] ?? false,
                      onChanged: (newValue) {
                        _controller.updateBillingAddress(id, newValue);
                      },
                    ),
                    Divider(height: 1, color: Colors.grey.shade200),
                    CheckboxListTile(
                      title: const Text(
                        "Shipping Address",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: const Text(
                        "Deliver orders to this address",
                        style: TextStyle(fontSize: 12),
                      ),
                      secondary: Icon(
                        Icons.local_shipping_outlined,
                        color: AppColors.primary,
                      ),
                      activeColor: AppColors.primary,
                      value: _controller.shippingAddress[id] ?? false,
                      onChanged: (newValue) {
                        _controller.updateShippingAddress(id, newValue);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        foregroundColor: Colors.grey.shade700,
                        side: BorderSide(color: Colors.grey.shade300, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        _controller.setEditing(id, false);
                        _controller.updateValidationState(id, false);
                        Get.back();
                      },
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        if (formKey.currentState != null) {
                          if (formKey.currentState!.validate()) {
                            if (id == 'new') {
                              await _controller.addNewAddress(id);
                            } else {
                              await _controller.updatePersonalInfo(id);
                            }
                            _controller.setEditing(id, false);
                          } else {
                            // Trigger auto-validation if the form fails validation.
                            _controller.updateValidationState(id, true);
                          }
                        }
                      },
                      child: Text(
                        id == 'new' ? 'Add Address' : 'Save Changes',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBox(address) {
    final id = address?.sId ?? 'defaultKey';

    return Obx(() {
      bool isEditing = _controller.isEditing[id] ?? false;

      return Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isEditing ? Colors.transparent : AppColors.primary.withValues(alpha: 0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isEditing) ...[
                // Header with name and badges
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.location_on,
                        color: AppColors.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${address.contactName}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${address.mobileNumber}',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 16),

                // Address Details
                _buildAddressRow(Icons.email_outlined, address.emailId),
                const SizedBox(height: 10),
                _buildAddressRow(Icons.home_outlined, address.address),
                if (address.landmark != null && address.landmark.toString().isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _buildAddressRow(Icons.location_searching, address.landmark),
                ],
                const SizedBox(height: 10),
                _buildAddressRow(
                  Icons.pin_drop_outlined,
                  '${address.city}, ${address.state} - ${address.pinCode}',
                ),
                const SizedBox(height: 10),
                _buildAddressRow(Icons.public, address.country),

                // Address Type Badges
                if (address.shippingAddress == true || address.billingAddress == true) ...[
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (address.shippingAddress == true)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.blue.shade200,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.local_shipping_outlined,
                                color: Colors.blue.shade700,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Shipping',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (address.billingAddress == true)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.green.shade200,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.receipt_long_outlined,
                                color: Colors.green.shade700,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Billing',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.green.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],

                const SizedBox(height: 20),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          foregroundColor: AppColors.primary,
                          side: BorderSide(color: AppColors.primary, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          _controller.setEditingValues(address, id);
                          _controller.setEditing(id, true);
                        },
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text(
                          'Edit',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          foregroundColor: Colors.red.shade600,
                          side: BorderSide(color: Colors.red.shade300, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () async {
                          // Show confirmation dialog
                          final confirm = await showDialog<bool>(
                            context: Get.context!,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                title: Row(
                                  children: [
                                    Icon(
                                      Icons.warning_amber_rounded,
                                      color: Colors.orange.shade600,
                                      size: 28,
                                    ),
                                    const SizedBox(width: 12),
                                    const Text(
                                      'Remove Address',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                content: const Text(
                                  'Are you sure you want to remove this address? This action cannot be undone.',
                                  style: TextStyle(fontSize: 15),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(false),
                                    child: Text(
                                      'Cancel',
                                      style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red.shade600,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    onPressed: () => Navigator.of(context).pop(true),
                                    child: const Text(
                                      'Remove',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );

                          // If user confirmed, remove the address
                          if (confirm == true) {
                            _controller.removePersonalInfo(id);
                          }
                        },
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: const Text(
                          'Remove',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      );
    });
  }

  Widget _buildAddressRow(IconData icon, String? text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.grey.shade600,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text ?? '',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade800,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool isEmail = false,
    bool isPhoneNumber = false,
    bool isEnabled = true,
    bool isRequired = false,
    IconData? icon,
    int maxLines = 1,
  }) {
    final brightness = Theme.of(Get.context!).brightness;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        enabled: isEnabled,
        controller: controller,
        maxLines: maxLines,
        cursorColor: brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
        keyboardType: isPhoneNumber ? TextInputType.phone : TextInputType.text,
        validator: (value) {
          if (isRequired && (value == null || value.isEmpty)) {
            return '$label is required';
          }
          if (isEmail && value != null) {
            if (!RegExp(
              r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
            ).hasMatch(value)) {
              return 'Please enter a valid email';
            }
          }
          if (isPhoneNumber && value != null) {
            if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
              return 'Please enter a valid 10-digit mobile number';
            }
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon, color: AppColors.primary) : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          filled: true,
          fillColor: isEnabled ? Colors.white : Colors.grey.shade100,
        ),
      ),
    );
  }

  Widget _buildPincodeField(
    String label,
    TextEditingController controller,
    String id,
  ) {
    final brightness = Theme.of(Get.context!).brightness;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        cursorColor: brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
        controller: controller,
        keyboardType: TextInputType.number,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '$label is required';
          }
          if (value.length != 6) {
            return 'Please enter a valid 6-digit pincode';
          }
          return null;
        },
        onChanged: (value) async {
          if (value.length == 6) {
            await _controller.fetchStateAndCountry(value, id);
          }
        },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(Icons.markunread_mailbox_outlined, color: AppColors.primary),
          suffixIcon: controller.text.length == 6
              ? Icon(Icons.check_circle, color: Colors.green.shade600)
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}
