

import 'package:flutter/material.dart';

import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';
class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<FoodAppProvider>(
      builder: (context, provider, child) {
        if (provider.cart.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.grey[300]),
                SizedBox(height: 16),
                Text('Your cart is empty', style: TextStyle(fontSize: 18, color: Colors.grey)),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: provider.cart.length,
                itemBuilder: (context, index) {
                  final cartItem = provider.cart[index];
                  return Card(
                    margin: EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(cartItem.item.name),
                      subtitle: Text('${provider.currency}${cartItem.item.price} each'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove_circle, color: Colors.red),
                            onPressed: () {
                              if (cartItem.quantity > 1) {
                                provider.updateCartQuantity(cartItem.item.id, cartItem.quantity - 1);
                              } else {
                                provider.removeFromCart(cartItem.item.id);
                              }
                            },
                          ),
                          Text('${cartItem.quantity}', style: TextStyle(fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: Icon(Icons.add_circle, color: Colors.green),
                            onPressed: () => provider.updateCartQuantity(cartItem.item.id, cartItem.quantity + 1),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.3), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal:', style: TextStyle(fontSize: 16)),
                      Text('${provider.currency}${provider.getCartSubtotal().toStringAsFixed(0)}'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Delivery:', style: TextStyle(fontSize: 16)),
                      Text('${provider.currency}${provider.deliveryFee.toStringAsFixed(0)}'),
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('${provider.currency}${provider.getCartTotal().toStringAsFixed(0)}',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFFF6B6B))),
                    ],
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF6B6B),
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => _showCheckoutDialog(context, provider),
                    child: Text('Place Order', style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _showCheckoutDialog(BuildContext context, FoodAppProvider provider) {
    final addressController = TextEditingController(text: provider.currentCustomerAddress ?? '');
    final phoneController = TextEditingController(text: provider.currentCustomerPhone ?? '');
    final instructionsController = TextEditingController();
    String paymentMethod = 'Cash on Delivery';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Checkout'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: phoneController,
                decoration: InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: addressController,
                decoration: InputDecoration(labelText: 'Delivery Address'),
                maxLines: 2,
              ),
              TextField(
                controller: instructionsController,
                decoration: InputDecoration(labelText: 'Special Instructions (Optional)'),
              ),
              SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: paymentMethod,
                decoration: InputDecoration(labelText: 'Payment Method'),
                items: ['Cash on Delivery', 'Card on Delivery', 'Online Payment']
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (val) => paymentMethod = val!,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              try {
                provider.placeOrder(
                  customerName: provider.currentCustomerName!,
                  customerPhone: phoneController.text.trim(),
                  deliveryAddress: addressController.text.trim(),
                  specialInstructions: instructionsController.text.trim(),
                  paymentMethod: paymentMethod,
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Order placed successfully!')),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B6B)),
            child: Text('Confirm Order', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

