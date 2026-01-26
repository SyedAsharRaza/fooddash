
import 'package:flutter/material.dart';

import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';
class RestaurantSettingsScreen extends StatefulWidget {
  @override
  _RestaurantSettingsScreenState createState() => _RestaurantSettingsScreenState();
}

class _RestaurantSettingsScreenState extends State<RestaurantSettingsScreen> {
  late TextEditingController nameController;
  late TextEditingController taglineController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController deliveryFeeController;
  late TextEditingController minOrderController;
  late TextEditingController currencyController;
  late TextEditingController newPasswordController;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<FoodAppProvider>(context, listen: false);
    nameController = TextEditingController(text: provider.restaurantName);
    taglineController = TextEditingController(text: provider.restaurantTagline);
    phoneController = TextEditingController(text: provider.restaurantPhone);
    addressController = TextEditingController(text: provider.restaurantAddress);
    deliveryFeeController = TextEditingController(text: provider.deliveryFee.toString());
    minOrderController = TextEditingController(text: provider.minOrderAmount.toString());
    currencyController = TextEditingController(text: provider.currency);
    newPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    taglineController.dispose();
    phoneController.dispose();
    addressController.dispose();
    deliveryFeeController.dispose();
    minOrderController.dispose();
    currencyController.dispose();
    newPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Restaurant Settings'),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('Basic Information', [
              _buildTextField(nameController, 'Restaurant Name', Icons.restaurant),
              _buildTextField(taglineController, 'Tagline', Icons.description),
              _buildTextField(phoneController, 'Phone', Icons.phone),
              _buildTextField(addressController, 'Address', Icons.location_on, maxLines: 2),
            ]),

            _buildSection('Pricing', [
              _buildTextField(deliveryFeeController, 'Delivery Fee', Icons.attach_money, isNumber: true),
              _buildTextField(minOrderController, 'Minimum Order Amount', Icons.shopping_cart, isNumber: true),
              _buildTextField(currencyController, 'Currency Symbol', Icons.money),
            ]),

            _buildSection('Security', [
              _buildTextField(newPasswordController, 'New Admin Password', Icons.lock, obscure: true),
            ]),

            SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveSettings,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF6B6B),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Save Settings', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ),
        ...children,
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon,
      {bool obscure = false, bool isNumber = false, int maxLines = 1}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Color(0xFFFF6B6B)),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFFFF6B6B), width: 2),
          ),
        ),
      ),
    );
  }

  void _saveSettings() {
    final provider = Provider.of<FoodAppProvider>(context, listen: false);

    provider.updateRestaurantSettings(
      name: nameController.text,
      tagline: taglineController.text,
      phone: phoneController.text,
      address: addressController.text,
      deliveryFee: double.tryParse(deliveryFeeController.text),
      minOrderAmount: double.tryParse(minOrderController.text),
      currency: currencyController.text,
    );

    if (newPasswordController.text.trim().isNotEmpty) {
      provider.updateAdminPassword(newPasswordController.text.trim());
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Settings saved successfully!')),
    );
    Navigator.pop(context);
  }
}

