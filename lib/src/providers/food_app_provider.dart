
import 'package:flutter/material.dart';
import 'package:my_food_app/src/models/category.dart';

import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order.dart';
import '../models/review.dart';

class FoodAppProvider extends ChangeNotifier {
  String _restaurantName = "Food Paradise";
  String _restaurantTagline = "Delicious food, delivered fast\n Created by Ashar Raza";
  String _adminPassword = "admin123";
  String _restaurantPhone = "+92 300 1234567";
  String _restaurantAddress = "123 Scheme 33, Karachi";
  double _deliveryFee = 50.0;
  double _minOrderAmount = 200.0;
  String _currency = "Rs.";

  String get restaurantName => _restaurantName;
  String get restaurantTagline => _restaurantTagline;
  String get restaurantPhone => _restaurantPhone;
  String get restaurantAddress => _restaurantAddress;
  double get deliveryFee => _deliveryFee;
  double get minOrderAmount => _minOrderAmount;
  String get currency => _currency;

  List<Category> _categories = [];
  List<Category> get categories => _categories.where((c) => c.isActive).toList();

  List<MenuItem> _menuItems = [];
  List<MenuItem> get menuItems => _menuItems;
  List<MenuItem> get availableMenuItems => _menuItems.where((item) => item.isAvailable).toList();

  List<CartItem> _cart = [];
  List<CartItem> get cart => _cart;

  List<Order> _orders = [];
  List<Order> get orders => _orders;

  List<Review> _reviews = [];
  List<Review> get reviews => _reviews;

  String? currentCustomerName;
  String? currentCustomerPhone;
  String? currentCustomerAddress;

  int _categoryCounter = 1;
  int _menuCounter = 1;
  int _orderCounter = 1000;
  int _reviewCounter = 1;

  Map<String, double> _promoCodes = {};
  Map<String, double> get promoCodes => _promoCodes;



  void updateRestaurantSettings({
    String? name,
    String? tagline,
    String? phone,
    String? address,
    double? deliveryFee,
    double? minOrderAmount,
    String? currency,
  }) {
    if (name != null && name.trim().isNotEmpty) _restaurantName = name;
    if (tagline != null) _restaurantTagline = tagline;
    if (phone != null) _restaurantPhone = phone;
    if (address != null) _restaurantAddress = address;
    if (deliveryFee != null && deliveryFee >= 0) _deliveryFee = deliveryFee;
    if (minOrderAmount != null && minOrderAmount >= 0) _minOrderAmount = minOrderAmount;
    if (currency != null && currency.trim().isNotEmpty) _currency = currency;
    notifyListeners();
  }

  void updateAdminPassword(String newPassword) {
    if (newPassword.trim().isNotEmpty) {
      _adminPassword = newPassword;
      notifyListeners();
    }
  }

  bool verifyAdminPassword(String password) {
    return password == _adminPassword;
  }



  void addPromoCode(String code, double discountPercentage) {
    if (code.trim().isNotEmpty && discountPercentage >= 0 && discountPercentage <= 100) {
      _promoCodes[code.toUpperCase()] = discountPercentage;
      notifyListeners();
    }
  }

  void removePromoCode(String code) {
    _promoCodes.remove(code.toUpperCase());
    notifyListeners();
  }

  double? applyPromoCode(String code, double subtotal) {
    String upperCode = code.toUpperCase();
    if (_promoCodes.containsKey(upperCode)) {
      return (subtotal * _promoCodes[upperCode]!) / 100;
    }
    return null;
  }

  static const List<IconData> availableIcons = [
    Icons.restaurant,
    Icons.fastfood,
    Icons.local_pizza,
    Icons.local_drink,
    Icons.cake,
    Icons.coffee,
    Icons.lunch_dining,
    Icons.dinner_dining,
    Icons.breakfast_dining,
    Icons.icecream,
    Icons.local_bar,
    Icons.ramen_dining,
    Icons.rice_bowl,
    Icons.soup_kitchen,
    Icons.bakery_dining,
    Icons.brunch_dining,
    Icons.emoji_food_beverage,
    Icons.set_meal,
    Icons.tapas,
  ];

  static const List<Color> availableColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.pink,
    Colors.teal,
    Colors.indigo,
    Colors.brown,
    Colors.deepOrange,
    Colors.lime,
    Colors.cyan,
    Colors.amber,
  ];

  void addCategory(String name, String description, int iconIndex, int colorIndex) {
    if (name.trim().isEmpty) return;

    _categories.add(Category(
      id: 'C${_categoryCounter++}',
      name: name.trim(),
      description: description.trim(),
      icon: availableIcons[iconIndex % availableIcons.length],
      color: availableColors[colorIndex % availableColors.length],
      isActive: true,
    ));
    notifyListeners();
  }

  void updateCategory(String id, String name, String description, int iconIndex, int colorIndex) {
    int index = _categories.indexWhere((cat) => cat.id == id);
    if (index != -1 && name.trim().isNotEmpty) {
      _categories[index].name = name.trim();
      _categories[index].description = description.trim();
      _categories[index].icon = availableIcons[iconIndex % availableIcons.length];
      _categories[index].color = availableColors[colorIndex % availableColors.length];
      notifyListeners();
    }
  }

  void toggleCategoryStatus(String id) {
    int index = _categories.indexWhere((cat) => cat.id == id);
    if (index != -1) {
      _categories[index].isActive = !_categories[index].isActive;
      notifyListeners();
    }
  }

  void deleteCategory(String id) {
    bool hasItems = _menuItems.any((item) => item.categoryId == id);
    if (hasItems) {
      throw Exception('Cannot delete category with existing menu items. Please delete or reassign menu items first.');
    }
    _categories.removeWhere((cat) => cat.id == id);
    notifyListeners();
  }

  Category? getCategoryById(String id) {
    try {
      return _categories.firstWhere((cat) => cat.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Category> getAllCategories() {
    return List.from(_categories);
  }



  void addMenuItem({
    required String name,
    required String description,
    required double price,
    required String categoryId,
    int preparationTime = 30,
    List<String> ingredients = const [],
  }) {
    if (name.trim().isEmpty || price <= 0) return;

    _menuItems.add(MenuItem(
      id: 'M${_menuCounter++}',
      name: name.trim(),
      description: description.trim(),
      price: price,
      categoryId: categoryId,
      preparationTime: preparationTime,
      ingredients: ingredients.where((i) => i.trim().isNotEmpty).toList(),
      isAvailable: true,
    ));
    notifyListeners();
  }

  void updateMenuItem({
    required String id,
    required String name,
    required String description,
    required double price,
    required String categoryId,
    required int preparationTime,
    required List<String> ingredients,
  }) {
    int index = _menuItems.indexWhere((item) => item.id == id);
    if (index != -1 && name.trim().isNotEmpty && price > 0) {
      _menuItems[index].name = name.trim();
      _menuItems[index].description = description.trim();
      _menuItems[index].price = price;
      _menuItems[index].categoryId = categoryId;
      _menuItems[index].preparationTime = preparationTime;
      _menuItems[index].ingredients = ingredients.where((i) => i.trim().isNotEmpty).toList();
      notifyListeners();
    }
  }

  void toggleItemAvailability(String id) {
    int index = _menuItems.indexWhere((item) => item.id == id);
    if (index != -1) {
      _menuItems[index].isAvailable = !_menuItems[index].isAvailable;
      notifyListeners();
    }
  }

  void deleteMenuItem(String id) {
    _menuItems.removeWhere((item) => item.id == id);
    _cart.removeWhere((cartItem) => cartItem.item.id == id);
    notifyListeners();
  }

  List<MenuItem> getMenuItemsByCategory(String categoryId) {
    return _menuItems.where((item) => item.categoryId == categoryId && item.isAvailable).toList();
  }

  List<MenuItem> searchMenuItems(String query) {
    if (query.trim().isEmpty) return availableMenuItems;

    String lowerQuery = query.toLowerCase();
    return _menuItems.where((item) =>
    item.isAvailable && (
        item.name.toLowerCase().contains(lowerQuery) ||
            item.description.toLowerCase().contains(lowerQuery) ||
            item.ingredients.any((ing) => ing.toLowerCase().contains(lowerQuery))
    )
    ).toList();
  }

  void addToCart(MenuItem item, {String? specialInstructions}) {
    if (!item.isAvailable) return;

    int index = _cart.indexWhere((cartItem) => cartItem.item.id == item.id);
    if (index != -1) {
      _cart[index].quantity++;
      if (specialInstructions != null && specialInstructions.trim().isNotEmpty) {
        _cart[index].specialInstructions = specialInstructions;
      }
    } else {
      _cart.add(CartItem(
        item: item,
        quantity: 1,
        specialInstructions: specialInstructions,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(String itemId) {
    _cart.removeWhere((cartItem) => cartItem.item.id == itemId);
    notifyListeners();
  }

  void updateCartQuantity(String itemId, int quantity) {
    int index = _cart.indexWhere((cartItem) => cartItem.item.id == itemId);
    if (index != -1) {
      if (quantity > 0) {
        _cart[index].quantity = quantity;
      } else {
        _cart.removeAt(index);
      }
      notifyListeners();
    }
  }

  void updateCartInstructions(String itemId, String instructions) {
    int index = _cart.indexWhere((cartItem) => cartItem.item.id == itemId);
    if (index != -1) {
      _cart[index].specialInstructions = instructions.trim().isEmpty ? null : instructions.trim();
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  double getCartSubtotal() {
    return _cart.fold(0.0, (sum, item) => sum + item.getTotal());
  }

  double getCartTotal() {
    return getCartSubtotal() + _deliveryFee;
  }

  int getCartItemCount() {
    return _cart.fold(0, (sum, item) => sum + item.quantity);
  }



  String placeOrder({
    required String customerName,
    String? customerPhone,
    String? deliveryAddress,
    String? specialInstructions,
    String paymentMethod = 'Cash on Delivery',
    double discount = 0.0,
  }) {
    if (_cart.isEmpty) throw Exception('Cart is empty');
    if (getCartSubtotal() < _minOrderAmount) {
      throw Exception('Minimum order amount is $_currency${_minOrderAmount.toStringAsFixed(0)}');
    }

    List<CartItem> orderItems = _cart.map((c) => CartItem(
      item: c.item,
      quantity: c.quantity,
      specialInstructions: c.specialInstructions,
    )).toList();

    String orderId = 'O${_orderCounter++}';

    _orders.add(Order(
      id: orderId,
      customerName: customerName.trim(),
      customerPhone: customerPhone?.trim(),
      deliveryAddress: deliveryAddress?.trim(),
      items: orderItems,
      status: 'pending',
      orderTime: DateTime.now(),
      paymentMethod: paymentMethod,
      deliveryFee: _deliveryFee,
      discount: discount,
      specialInstructions: specialInstructions?.trim(),
    ));

    _cart.clear();
    notifyListeners();

    return orderId;
  }

  void updateOrderStatus(String orderId, String newStatus) {
    int index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index].status = newStatus;
      if (newStatus == 'delivered') {
        _orders[index].deliveryTime = DateTime.now();
      }
      notifyListeners();
    }
  }

  void cancelOrder(String orderId) {
    int index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1 && _orders[index].status == 'pending') {
      _orders[index].status = 'cancelled';
      notifyListeners();
    }
  }

  List<Order> getCustomerOrders(String customerName) {
    return _orders.where((o) => o.customerName == customerName).toList()
      ..sort((a, b) => b.orderTime.compareTo(a.orderTime));
  }

  List<Order> getOrdersByStatus(String status) {
    return _orders.where((o) => o.status == status).toList()
      ..sort((a, b) => b.orderTime.compareTo(a.orderTime));
  }

  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      return null;
    }
  }


  void addReview({
    required String menuItemId,
    required String customerName,
    required double rating,
    required String comment,
  }) {
    if (rating < 1 || rating > 5) return;

    _reviews.add(Review(
      id: 'R${_reviewCounter++}',
      menuItemId: menuItemId,
      customerName: customerName.trim(),
      rating: rating,
      comment: comment.trim(),
      reviewTime: DateTime.now(),
    ));

    _updateMenuItemRating(menuItemId);
    notifyListeners();
  }

  void _updateMenuItemRating(String menuItemId) {
    List<Review> itemReviews = _reviews.where((r) => r.menuItemId == menuItemId).toList();
    if (itemReviews.isEmpty) return;

    double avgRating = itemReviews.fold(0.0, (sum, review) => sum + review.rating) / itemReviews.length;

    int index = _menuItems.indexWhere((item) => item.id == menuItemId);
    if (index != -1) {
      _menuItems[index].rating = avgRating;
      _menuItems[index].reviewCount = itemReviews.length;
    }
  }

  List<Review> getReviewsForItem(String menuItemId) {
    return _reviews.where((r) => r.menuItemId == menuItemId).toList()
      ..sort((a, b) => b.reviewTime.compareTo(a.reviewTime));
  }


  int getTotalOrders() => _orders.length;

  int getCompletedOrders() => _orders.where((o) => o.status == 'delivered').length;

  int getPendingOrders() => _orders.where((o) => o.status == 'pending').length;

  double getTotalRevenue() {
    return _orders
        .where((o) => o.status == 'delivered')
        .fold(0.0, (sum, order) => sum + order.getTotal());
  }

  Map<String, int> getPopularItems() {
    Map<String, int> itemCount = {};
    for (var order in _orders.where((o) => o.status == 'delivered')) {
      for (var item in order.items) {
        itemCount[item.item.name] = (itemCount[item.item.name] ?? 0) + item.quantity;
      }
    }
    return itemCount;
  }
}