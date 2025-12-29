
import 'cart_item.dart';

class Order {
  String id;
  String customerName;
  String? customerPhone;
  String? deliveryAddress;
  List<CartItem> items;
  String status;
  DateTime orderTime;
  DateTime? deliveryTime;
  String paymentMethod;
  double deliveryFee;
  double discount;
  String? specialInstructions;

  Order({
    required this.id,
    required this.customerName,
    this.customerPhone,
    this.deliveryAddress,
    required this.items,
    required this.status,
    required this.orderTime,
    this.deliveryTime,
    this.paymentMethod = 'Cash on Delivery',
    this.deliveryFee = 0.0,
    this.discount = 0.0,
    this.specialInstructions,
  });

  double getSubtotal() {
    return items.fold(0.0, (sum, item) => sum + item.getTotal());
  }

  double getTotal() {
    return getSubtotal() + deliveryFee - discount;
  }

  String getEstimatedTime() {
    int maxPrepTime = items.fold(0, (max, item) =>
    item.item.preparationTime > max ? item.item.preparationTime : max
    );
    return '${maxPrepTime + 15}-${maxPrepTime + 25} mins';
  }
}