import 'package:flutter/material.dart';

import '../../models/category.dart';
import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';
class ManageCategoriesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Categories'),
        backgroundColor: Color(0xFFFF6B6B),
      ),
      body: Consumer<FoodAppProvider>(
        builder: (context, provider, child) {
          final allCategories = provider.getAllCategories();

          if (allCategories.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.category_outlined, size: 100, color: Colors.grey[300]),
                  SizedBox(height: 16),
                  Text('No categories yet', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  SizedBox(height: 8),
                  Text('Add your first category to get started!', style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: allCategories.length,
            itemBuilder: (context, index) {
              final category = allCategories[index];
              return Card(
                margin: EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: category.color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(category.icon, color: category.color),
                  ),
                  title: Text(category.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(category.description),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Switch(
                        value: category.isActive,
                        activeColor: Color(0xFFFF6B6B),
                        onChanged: (val) => provider.toggleCategoryStatus(category.id),
                      ),
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _showCategoryDialog(context, provider, category),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteCategory(context, provider, category),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Color(0xFFFF6B6B),
        onPressed: () => _showCategoryDialog(context, Provider.of<FoodAppProvider>(context, listen: false), null),
        label: Text('Add Category', style: TextStyle(color: Colors.white)),
        icon: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showCategoryDialog(BuildContext context, FoodAppProvider provider, Category? category) {
    final nameController = TextEditingController(text: category?.name ?? '');
    final descController = TextEditingController(text: category?.description ?? '');
    int selectedIcon = category != null
        ? FoodAppProvider.availableIcons.indexOf(category.icon)
        : 0;
    int selectedColor = category != null
        ? FoodAppProvider.availableColors.indexOf(category.color)
        : 0;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(category == null ? 'Add Category' : 'Edit Category'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: 'Category Name'),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: descController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                SizedBox(height: 16),
                Text('Select Icon:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: List.generate(FoodAppProvider.availableIcons.length, (index) {
                    return GestureDetector(
                      onTap: () => setState(() => selectedIcon = index),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: selectedIcon == index ? Color(0xFFFF6B6B) : Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          FoodAppProvider.availableIcons[index],
                          color: selectedIcon == index ? Colors.white : Colors.black,
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 16),
                Text('Select Color:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: List.generate(FoodAppProvider.availableColors.length, (index) {
                    return GestureDetector(
                      onTap: () => setState(() => selectedColor = index),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: FoodAppProvider.availableColors[index],
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedColor == index ? Colors.black : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (category == null) {
                  provider.addCategory(
                    nameController.text,
                    descController.text,
                    selectedIcon,
                    selectedColor,
                  );
                } else {
                  provider.updateCategory(
                    category.id,
                    nameController.text,
                    descController.text,
                    selectedIcon,
                    selectedColor,
                  );
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(category == null ? 'Category added!' : 'Category updated!')),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B6B)),
              child: Text(category == null ? 'Add' : 'Update', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteCategory(BuildContext context, FoodAppProvider provider, Category category) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Category'),
        content: Text('Are you sure you want to delete "${category.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              try {
                provider.deleteCategory(category.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Category deleted')),
                );
              } catch (e) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
