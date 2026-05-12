class OrderModel {
  final String id;
  final String orderNumber;
  final DateTime date;
  final OrderStatus status;
  final double totalAmount;
  final double subtotal;
  final double tax;
  final double serviceCharge;
  final double advancePayment;
  final String restaurantName;
  final String restaurantBranch;
  final String restaurantAddress;
  final String restaurantPhone;
  final List<OrderItem> items;
  final OrderType type;
  final String? thumbnail;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.date,
    required this.status,
    required this.totalAmount,
    required this.subtotal,
    required this.tax,
    required this.serviceCharge,
    required this.advancePayment,
    required this.restaurantName,
    required this.restaurantBranch,
    required this.restaurantAddress,
    required this.restaurantPhone,
    required this.items,
    required this.type,
    this.thumbnail,
  });
}

class OrderItem {
  final String name;
  final int quantity;
  final double price;
  final List<String> options;

  OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
    this.options = const [],
  });
}

enum OrderStatus { delivered, cancelled, preparing }
enum OrderType { dineIn, delivery }
