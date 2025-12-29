
import 'menu_item.dart';

class CartItem {
  MenuItem item;
  int quantity;
  String? specialInstructions;

  CartItem({
    required this.item,
    required this.quantity,
    this.specialInstructions,
  });

  double getTotal() => item.price * quantity;
}