import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/food_app_provider.dart';

class DeliveryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delivery Management'),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: Consumer<FoodAppProvider>(
        builder: (context, provider, child) {
          final readyOrders = provider.getOrdersByStatus('ready');

          if (readyOrders.isEmpty) {
            return Center(child: Text('No orders ready for delivery'));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: readyOrders.length,
            itemBuilder: (context, index) {
              final order = readyOrders[index];
              return Card(
                margin: EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text('Order ${order.id}'),
                  subtitle: Text('Customer: ${order.customerName}'),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () {
                      provider.updateOrderStatus(order.id, 'delivered');
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Order marked as delivered')),
                      );
                    },
                    child: Text('Deliver', style: TextStyle(color: Colors.white)),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
