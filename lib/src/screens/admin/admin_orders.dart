import 'package:flutter/material.dart';

import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';
class AdminOrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Orders'),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: Consumer<FoodAppProvider>(
        builder: (context, provider, child) {
          if (provider.orders.isEmpty) {
            return Center(child: Text('No orders yet', style: TextStyle(fontSize: 18, color: Colors.grey)));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: provider.orders.length,
            itemBuilder: (context, index) {
              final order = provider.orders[index];
              return Card(
                margin: EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ExpansionTile(
                  title: Text('Order ${order.id}', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${order.customerName} - ${order.status}'),
                  trailing: Text('${provider.currency}${order.getTotal().toStringAsFixed(0)}',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF6B6B))),
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (order.customerPhone != null)
                            Text('Phone: ${order.customerPhone}'),
                          if (order.deliveryAddress != null)
                            Text('Address: ${order.deliveryAddress}'),
                          Text('Time: ${order.orderTime.toString().substring(0, 16)}'),
                          SizedBox(height: 8),
                          Text('Items:', style: TextStyle(fontWeight: FontWeight.bold)),
                          ...order.items.map((item) => Padding(
                            padding: EdgeInsets.only(left: 16, top: 4),
                            child: Text('${item.item.name} x${item.quantity}'),
                          )),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
