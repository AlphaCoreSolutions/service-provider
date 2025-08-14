import 'package:intl/intl.dart';

class OrderManager {
  static final List<Map<String, dynamic>> _orders = [];

  static void addOrder(String name, String price, int quantity) {
    String formattedTime = DateFormat('hh:mm a').format(DateTime.now());
    String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _orders.add({
      'name': name,
      'price': price,
      'quantity': quantity,
      'time': formattedTime,
      'date': formattedDate,
    });
  }

  static List<Map<String, dynamic>> getOrders() {
    return _orders;
  }
}
