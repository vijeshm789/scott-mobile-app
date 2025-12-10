import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/add_address_controller.dart';
import 'package:scott_mobile_app/models/enum.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_text_field_v1.dart';

class AddAddressBody extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  AddAddressBody({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final AddAddressController _controller;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(
        () => SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Container(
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
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.add_location_alt_rounded,
                            color: Colors.blue.shade700,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Add New Address',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Fill in the details below',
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
                    const SizedBox(height: 24),
                    const Divider(height: 1),
                    const SizedBox(height: 24),

                    // Contact Information Section
                    _buildSectionHeader(
                      icon: Icons.person_outline,
                      title: 'Contact Information',
                      color: Colors.blue.shade700,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.contactNameController!,
                      hintText: "Enter Contact Name",
                      labelText: "Contact Name",
                      errorMsg: 'Contact name is required',
                      inputType: InputType.text,
                      isPhoneCode: false,
                      controller: _controller,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.emailIdController!,
                      hintText: "Enter Email",
                      labelText: "Email",
                      errorMsg: 'Enter valid email',
                      inputType: InputType.email,
                      isPhoneCode: false,
                      controller: _controller,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController:
                          _controller.mobileNumberController!,
                      hintText: "Enter Mobile Number",
                      labelText: "Mobile Number",
                      errorMsg: 'Enter valid mobile number',
                      inputType: InputType.number,
                      isPhoneCode: true,
                      controller: _controller,
                    ),
                    const SizedBox(height: 24),

                    // Address Details Section
                    _buildSectionHeader(
                      icon: Icons.home_outlined,
                      title: 'Address Details',
                      color: Colors.green.shade700,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.addressController!,
                      hintText: "Enter Address",
                      labelText: "Address",
                      errorMsg: 'Address is required',
                      inputType: InputType.text,
                      isPhoneCode: false,
                      controller: _controller,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.landmarkController!,
                      hintText: "Enter Landmark",
                      labelText: "Landmark",
                      errorMsg: null,
                      inputType: InputType.text,
                      isPhoneCode: false,
                      controller: _controller,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.pincodeController!,
                      hintText: "Enter Pincode",
                      labelText: "Pincode",
                      errorMsg: 'Pincode is required',
                      inputType: InputType.number,
                      isPhoneCode: false,
                      controller: _controller,
                      isTextChanged: true,
                      onTextChange: (value) {
                        _controller.onPinCodeChange(value, context);
                      },
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.cityController!,
                      hintText: "Enter City",
                      labelText: "City",
                      errorMsg: 'City is required',
                      inputType: InputType.text,
                      isPhoneCode: false,
                      isReadOnly: false,
                      controller: _controller,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.stateController!,
                      hintText: "Enter State",
                      labelText: "State",
                      errorMsg: 'State is required',
                      inputType: InputType.text,
                      enabled: false,
                      isPhoneCode: false,
                      isReadOnly: true,
                      controller: _controller,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFieldV1(
                      textEditingController: _controller.countryController!,
                      hintText: "Enter Country",
                      labelText: "Country",
                      errorMsg: 'Country is required',
                      enabled: false,
                      inputType: InputType.text,
                      isPhoneCode: false,
                      isReadOnly: true,
                      controller: _controller,
                    ),
                    const SizedBox(height: 24),

                    // Address Type Section
                    _buildSectionHeader(
                      icon: Icons.label_outline,
                      title: 'Address Type',
                      color: Colors.orange.shade700,
                    ),
                    const SizedBox(height: 8),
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
                              color: Colors.green.shade600,
                            ),
                            activeColor: Colors.green.shade600,
                            value: _controller.billingAddress.value,
                            onChanged: (newValue) {
                              _controller.billingAddress.value = newValue!;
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
                              color: Colors.blue.shade600,
                            ),
                            activeColor: Colors.blue.shade600,
                            value: _controller.shippingAddress.value,
                            onChanged: (bool? newValue) {
                              _controller.shippingAddress.value = newValue!;
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Submit Button
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade600,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();
                              _controller.addAddress();
                            }
                          },
                          child: Text(
                            _controller.btnText.value,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
