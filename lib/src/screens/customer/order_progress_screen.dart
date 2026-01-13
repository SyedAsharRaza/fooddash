
import 'package:flutter/material.dart';

import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';
class OrderProgressScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<FoodAppProvider>(
      builder: (context, provider, child) {
        final activeOrders = provider.orders
            .where((o) => o.customerName == provider.currentCustomerName &&
            o.status != 'delivered' && o.status != 'cancelled')
            .toList();

        if (activeOrders.isEmpty) {
          return Center(child: Text('No active orders'));
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: activeOrders.length,
          itemBuilder: (context, index) {
            final order = activeOrders[index];
            return Card(
              margin: EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Order ${order.id}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        Text('${provider.currency}${order.getTotal().toStringAsFixed(0)}',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF6B6B))),
                      ],
                    ),
                    SizedBox(height: 12),
                    _buildStatusIndicator(order.status),
                    SizedBox(height: 12),
                    Text('Estimated time: ${order.getEstimatedTime()}'),
                    SizedBox(height: 8),
                    ...order.items.map((item) => Text('${item.item.name} x${item.quantity}')),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildStatusIndicator(String status) {
    List<String> statuses = ['pending', 'preparing', 'ready', 'delivered'];
    int currentIndex = statuses.indexOf(status);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(4, (index) {
        bool isActive = index <= currentIndex;
        return Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? Color(0xFFFF6B6B) : Colors.grey[300],
              ),
              child: Icon(_getIcon(statuses[index]), color: Colors.white, size: 20),
            ),
            SizedBox(height: 4),
            Text(statuses[index], style: TextStyle(fontSize: 10)),
          ],
        );
      }),
    );
  }

  IconData _getIcon(String status) {
    switch (status) {
      case 'pending': return Icons.access_time;
      case 'preparing': return Icons.restaurant;
      case 'ready': return Icons.check_circle;
      case 'delivered': return Icons.done_all;
      default: return Icons.help;
    }
  }
}


