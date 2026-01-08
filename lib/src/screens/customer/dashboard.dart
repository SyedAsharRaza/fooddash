
import 'package:flutter/material.dart';

import '../../../main.dart';
import '../../providers/food_app_provider.dart';
import 'package:provider/provider.dart';

import '../login/login_screen.dart';
import 'cart_screen.dart';
import 'menu_screen.dart';
import 'order_history_screen.dart';
import 'order_progress_screen.dart';
class CustomerDashboard extends StatefulWidget {
  @override
  _CustomerDashboardState createState() => _CustomerDashboardState();
}

class _CustomerDashboardState extends State<CustomerDashboard> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      MenuScreen(),
      CartScreen(),
      OrderProgressScreen(),
      OrderHistoryScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Consumer<FoodAppProvider>(
          builder: (context, provider, child) => Text(provider.restaurantName),
        ),
        backgroundColor: Color(0xFFFF6B6B),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xFFFF6B6B),
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
          BottomNavigationBarItem(
            icon: Consumer<FoodAppProvider>(
              builder: (context, provider, child) {
                final count = provider.getCartItemCount();
                return Stack(
                  children: [
                    Icon(Icons.shopping_cart),
                    if (count > 0)
                      Positioned(
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                          child: Text(
                            '$count',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.hourglass_empty), label: 'Progress'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}