
import 'package:flutter/material.dart';

import '../../models/menu_item.dart';
import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';

import 'manage_categories.dart';
class ManageMenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Menu'),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: Consumer<FoodAppProvider>(
        builder: (context, provider, child) {
          if (provider.categories.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.warning_amber, size: 80, color: Colors.orange),
                  SizedBox(height: 16),
                  Text('Please add categories first!', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ManageCategoriesScreen()),
                    ),
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B6B)),
                    child: Text('Go to Categories', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          }

          if (provider.menuItems.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.restaurant_outlined, size: 100, color: Colors.grey[300]),
                  SizedBox(height: 16),
                  Text('No menu items yet', style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: provider.menuItems.length,
            itemBuilder: (context, index) {
              final item = provider.menuItems[index];
              final category = provider.getCategoryById(item.categoryId);

              return Card(
                margin: EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: category?.color.withOpacity(0.2) ?? Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(category?.icon ?? Icons.restaurant, color: category?.color),
                  ),
                  title: Text(item.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${category?.name ?? 'Unknown'} - ${provider.currency}${item.price}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.isAvailable ? Icons.check_circle : Icons.cancel,
                        color: item.isAvailable ? Colors.green : Colors.red,
                      ),
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _showMenuDialog(context, provider, item),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteMenuItem(context, provider, item),
                      ),
                    ],
                  ),
                  onTap: () => provider.toggleItemAvailability(item.id),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Color(0xFFFF6B6B),
        onPressed: () => _showMenuDialog(context, Provider.of<FoodAppProvider>(context, listen: false), null),
        label: Text('Add Item', style: TextStyle(color: Colors.white)),
        icon: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showMenuDialog(BuildContext context, FoodAppProvider provider, MenuItem? item) {
    final nameController = TextEditingController(text: item?.name ?? '');
    final descController = TextEditingController(text: item?.description ?? '');
    final priceController = TextEditingController(text: item?.price.toString() ?? '');
    final prepTimeController = TextEditingController(text: item?.preparationTime.toString() ?? '30');
    final ingredientsController = TextEditingController(text: item?.ingredients.join(', ') ?? '');
    String selectedCategoryId = item?.categoryId ?? provider.categories.first.id;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(item == null ? 'Add Menu Item' : 'Edit Menu Item'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: InputDecoration(labelText: 'Name')),
              TextField(controller: descController, decoration: InputDecoration(labelText: 'Description')),
              TextField(
                controller: priceController,
                decoration: InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: prepTimeController,
                decoration: InputDecoration(labelText: 'Prep Time (minutes)'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: ingredientsController,
                decoration: InputDecoration(labelText: 'Ingredients (comma separated)'),
              ),
              SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedCategoryId,
                decoration: InputDecoration(labelText: 'Category'),
                items: provider.categories.map((cat) {
                  return DropdownMenuItem(value: cat.id, child: Text(cat.name));
                }).toList(),
                onChanged: (val) => selectedCategoryId = val!,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final ingredients = ingredientsController.text
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();

              if (item == null) {
                provider.addMenuItem(
                  name: nameController.text,
                  description: descController.text,
                  price: double.tryParse(priceController.text) ?? 0,
                  categoryId: selectedCategoryId,
                  preparationTime: int.tryParse(prepTimeController.text) ?? 30,
                  ingredients: ingredients,
                );
              } else {
                provider.updateMenuItem(
                  id: item.id,
                  name: nameController.text,
                  description: descController.text,
                  price: double.tryParse(priceController.text) ?? 0,
                  categoryId: selectedCategoryId,
                  preparationTime: int.tryParse(prepTimeController.text) ?? 30,
                  ingredients: ingredients,
                );
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(item == null ? 'Item added!' : 'Item updated!')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B6B)),
            child: Text(item == null ? 'Add' : 'Update', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _deleteMenuItem(BuildContext context, FoodAppProvider provider, MenuItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Item'),
        content: Text('Delete "${item.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              provider.deleteMenuItem(item.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Item deleted')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

