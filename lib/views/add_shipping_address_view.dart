import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/widgets/custom_app_bar.dart';
import 'package:open_fashion/widgets/custom_button_widget.dart';
import 'package:open_fashion/widgets/custom_text_form_field.dart';
import 'package:open_fashion/widgets/title_of_page.dart';

class AddShippingAddressView extends StatefulWidget {
  const AddShippingAddressView({super.key, this.savedData});

  final dynamic savedData;

  @override
  State<AddShippingAddressView> createState() => _AddShippingAddressViewState();
}

class _AddShippingAddressViewState extends State<AddShippingAddressView> {
  // Text Editing Controllers
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();

  @override
  void dispose() {
    // Clean up the controllers when the widget is disposed
    _firstNameController.dispose();
    _lastNameController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  void _saveAddress() {
    // Handle save action with the controller values
    final String firstName = _firstNameController.text;
    final String lastName = _lastNameController.text;
    final String address = _addressController.text;
    final String city = _cityController.text;
    final String state = _stateController.text;
    final String zipCode = _zipCodeController.text;
    final String phoneNumber = _phoneNumberController.text;

    // You can now use these values to save the address
    print('First Name: $firstName');
    print('Last Name: $lastName');
    print('Address: $address');
    print('City: $city');
    print('State: $state');
    print('ZIP Code: $zipCode');
    print('Phone Number: $phoneNumber');

    // Add your save logic here (API call, database, etc.)
  }

  @override
  void initState() {
    if (widget.savedData != null) {
      _firstNameController.text = widget.savedData["firstName"];
      _lastNameController.text = widget.savedData["lastName"];
      _phoneNumberController.text = widget.savedData["phoneNumber"];
      _zipCodeController.text = widget.savedData["zipCode"];
      _stateController.text = widget.savedData["state"];
      _cityController.text = widget.savedData["city"];
      _addressController.text = widget.savedData["address"];
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> globalKey = GlobalKey();
    return Scaffold(
      appBar: CustomAppBar(backgroundColor: Colors.white),
      body: SingleChildScrollView(
        child: Form(
          key: globalKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const TitleOfPage(title: "Add shipping address"),
                    const SizedBox(height: 32.0),

                    // First Name & Last Name Row
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            controller: _firstNameController,
                            labelText: 'First name',
                          ),
                        ),
                        const SizedBox(width: 16.0),
                        Expanded(
                          child: CustomTextFormField(
                            controller: _lastNameController,
                            labelText: 'Last name',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),

                    // Address Field
                    CustomTextFormField(
                      controller: _addressController,
                      labelText: 'Address',
                    ),
                    const SizedBox(height: 16.0),

                    // City Field
                    CustomTextFormField(
                      controller: _cityController,
                      labelText: 'City',
                    ),
                    const SizedBox(height: 16.0),

                    // State & ZIP Code Row
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            controller: _stateController,
                            labelText: 'State',
                          ),
                        ),
                        const SizedBox(width: 16.0),
                        Expanded(
                          child: CustomTextFormField(
                            controller: _zipCodeController,
                            labelText: 'ZIP code',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),

                    // Phone Number Field
                    CustomTextFormField(
                      controller: _phoneNumberController,
                      labelText: 'Phone number',
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 32.0),

                    // Save Button
                  ],
                ),
              ),
              Gap(37),
              CustomButtonWidget(
                text: "Add now",
                onPressed: () {
                  if (globalKey.currentState!.validate()) {
                    final data = {
                      'firstName': _firstNameController.text,
                      'lastName': _lastNameController.text,
                      "address": _addressController.text,
                      "city": _cityController.text,
                      "state": _stateController.text,
                      "zipCode": _zipCodeController.text,
                      "phoneNumber": _phoneNumberController.text,
                    };
                    Navigator.pop(context, data);
                    setState(() {});
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
