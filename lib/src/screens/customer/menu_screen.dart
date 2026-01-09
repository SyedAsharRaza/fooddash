
import 'package:flutter/material.dart';

import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';
class MenuScreen extends StatefulWidget {
  @override
  _MenuScreenState createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String? selectedCategoryId;
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Consumer<FoodAppProvider>(
      builder: (context, provider, child) {
        if (provider.categories.isEmpty || provider.availableMenuItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.restaurant_outlined, size: 100, color: Colors.grey[300]),
                SizedBox(height: 16),
                Text('Menu coming soon!', style: TextStyle(fontSize: 18, color: Colors.grey)),
              ],
            ),
          );
        }

        final items = searchQuery.isNotEmpty
            ? provider.searchMenuItems(searchQuery)
            : selectedCategoryId != null
            ? provider.getMenuItemsByCategory(selectedCategoryId!)
            : provider.availableMenuItems;

        return Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: TextField(
                onChanged: (val) => setState(() => searchQuery = val),
                decoration: InputDecoration(
                  hintText: 'Search menu...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            Container(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: provider.categories.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildCategoryChip(null, 'All', Icons.apps, Colors.grey);
                  }
                  final category = provider.categories[index - 1];
                  return _buildCategoryChip(category.id, category.name, category.icon, category.color);
                },
              ),
            ),

            Expanded(
              child: items.isEmpty
                  ? Center(child: Text('No items found'))
                  : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final category = provider.getCategoryById(item.categoryId);

                  return Card(
                    margin: EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(12),
                      leading: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: category?.color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(category?.icon, color: category?.color),
                      ),
                      title: Text(item.name, style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text(item.description, maxLines: 2),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.star, size: 16, color: Colors.amber),
                              Text(' ${item.rating.toStringAsFixed(1)}'),
                              SizedBox(width: 16),
                              Icon(Icons.access_time, size: 16, color: Colors.grey),
                              Text(' ${item.preparationTime} min'),
                            ],
                          ),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('${provider.currency}${item.price.toStringAsFixed(0)}',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 30,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFFF6B6B),
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              ),
                              onPressed: () {
                                provider.addToCart(item);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('${item.name} added to cart')),
                                );
                              },
                              child: Text('Add', style: TextStyle(color: Colors.white)),
                            ),
                          ),

                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoryChip(String? id, String name, IconData icon, Color color) {
    final isSelected = selectedCategoryId == id;
    return Padding(
      padding: EdgeInsets.only(right: 8),
      child: FilterChip(
        selected: isSelected,
        label: Row(
          children: [
            Icon(icon, size: 18, color: isSelected ? Colors.white : color),
            SizedBox(width: 4),
            Text(name),
          ],
        ),
        selectedColor: color,
        backgroundColor: color.withOpacity(0.1),
        onSelected: (val) => setState(() => selectedCategoryId = val ? id : null),
      ),
    );
  }
}
