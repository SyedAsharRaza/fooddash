import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/food_app_provider.dart';

class OrderHistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<FoodAppProvider>(
      builder: (context, provider, child) {
        final customerOrders = provider.getCustomerOrders(provider.currentCustomerName!);

        if (customerOrders.isEmpty) {
          return Center(child: Text('No order history'));
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: customerOrders.length,
          itemBuilder: (context, index) {
            final order = customerOrders[index];
            return Card(
              margin: EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                title: Text('Order ${order.id}'),
                subtitle: Text('${order.status} - ${order.orderTime.toString().substring(0, 16)}'),
                trailing: Text('${provider.currency}${order.getTotal().toStringAsFixed(0)}',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF6B6B))),
                children: order.items.map((item) {
                  return ListTile(
                    title: Text(item.item.name),
                    trailing: Text('${item.quantity}x ${provider.currency}${item.getTotal().toStringAsFixed(0)}'),
                  );
                }).toList(),
              ),
            );
          },
        );
      },
    );
  }
}
