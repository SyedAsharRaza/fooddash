import 'package:flutter/material.dart';

import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';
class PromoCodesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Promo Codes'),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: Consumer<FoodAppProvider>(
        builder: (context, provider, child) {
          if (provider.promoCodes.isEmpty) {
            return Center(child: Text('No promo codes yet'));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: provider.promoCodes.length,
            itemBuilder: (context, index) {
              final code = provider.promoCodes.keys.elementAt(index);
              final discount = provider.promoCodes[code]!;

              return Card(
                margin: EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(code, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${discount.toStringAsFixed(0)}% off'),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.removePromoCode(code);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Promo code removed')),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Color(0xFFFF6B6B),
        onPressed: () => _showPromoDialog(context),
        label: Text('Add Promo', style: TextStyle(color: Colors.white)),
        icon: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showPromoDialog(BuildContext context) {
    final codeController = TextEditingController();
    final discountController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Promo Code'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: codeController,
              decoration: InputDecoration(labelText: 'Code (e.g., SAVE20)'),
              textCapitalization: TextCapitalization.characters,
            ),
            TextField(
              controller: discountController,
              decoration: InputDecoration(labelText: 'Discount %'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final provider = Provider.of<FoodAppProvider>(context, listen: false);
              provider.addPromoCode(
                codeController.text,
                double.tryParse(discountController.text) ?? 0,
              );
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Promo code added!')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B6B)),
            child: Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
