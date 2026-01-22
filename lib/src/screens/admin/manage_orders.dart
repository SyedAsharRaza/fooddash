
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/food_app_provider.dart';

class ManageOrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Orders'),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: Consumer<FoodAppProvider>(
        builder: (context, provider, child) {
          if (provider.orders.isEmpty) {
            return Center(child: Text('No orders to manage'));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: provider.orders.length,
            itemBuilder: (context, index) {
              final order = provider.orders[index];
              return Card(
                margin: EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text('Order ${order.id}'),
                  subtitle: Text('${order.customerName} - ${order.status}'),
                  trailing: DropdownButton<String>(
                    value: order.status,
                    items: ['pending', 'preparing', 'ready', 'delivered', 'cancelled']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) provider.updateOrderStatus(order.id, val);
                    },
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

