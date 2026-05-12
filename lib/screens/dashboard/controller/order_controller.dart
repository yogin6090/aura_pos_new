import 'package:aura_pos/screens/dashboard/model/order_model.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  var selectedFilter = "ALL ORDERS".obs;
  var searchQuery = "".obs;
  var allOrders = <OrderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockOrders();
  }

  void _loadMockOrders() {
    allOrders.value = [
      OrderModel(
        id: "1",
        orderNumber: "#ORD-5829",
        date: DateTime(2023, 10, 24, 20, 30),
        status: OrderStatus.delivered,
        subtotal: 118.50,
        tax: 10.07,
        serviceCharge: 11.85,
        advancePayment: 28.08,
        totalAmount: 112.34,
        restaurantName: "Aura Dine",
        restaurantBranch: "Downtown Branch",
        restaurantAddress: "122 Luxury Row, Emerald District, NY 10012",
        restaurantPhone: "+1 (555) 012-3456",
        thumbnail: "https://images.unsplash.com/photo-1544025162-d76694265947?q=80&w=2069&auto=format&fit=crop",
        type: OrderType.dineIn,
        items: [
          OrderItem(name: "Truffle Risotto", quantity: 1, price: 32.00, options: ["Extra Parmesan", "No Onions"]),
          OrderItem(name: "Aura Special Platter", quantity: 1, price: 58.50, options: ["Chef's Selection (Medium Rare)"]),
          OrderItem(name: "Classic Negroni", quantity: 2, price: 28.00, options: ["Double Garnish"]),
        ],
      ),
      OrderModel(
        id: "2",
        orderNumber: "#ORD-5712",
        date: DateTime(2023, 10, 21, 13, 15),
        status: OrderStatus.cancelled,
        subtotal: 32.00,
        tax: 2.70,
        serviceCharge: 3.20,
        advancePayment: 0.00,
        totalAmount: 37.90,
        restaurantName: "Skyline Grill",
        restaurantBranch: "Uptown Branch",
        restaurantAddress: "45 Sky Deck, Height Heights, NY 10022",
        restaurantPhone: "+1 (555) 987-6543",
        thumbnail: "https://images.unsplash.com/photo-1552566626-52f8b828add9?q=80&w=2070&auto=format&fit=crop",
        type: OrderType.delivery,
        items: [
          OrderItem(name: "Aura Special Platter", quantity: 1, price: 32.00),
        ],
      ),
      OrderModel(
        id: "3",
        orderNumber: "#ORD-4921",
        date: DateTime(2023, 10, 18, 19, 45),
        status: OrderStatus.delivered,
        subtotal: 124.00,
        tax: 10.54,
        serviceCharge: 12.40,
        advancePayment: 24.80,
        totalAmount: 122.14,
        restaurantName: "Grilled Ribs",
        restaurantBranch: "Harbor Branch",
        restaurantAddress: "56 West Pier, Bay View, NY 10034",
        restaurantPhone: "+1 (555) 321-7654",
        thumbnail: "https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?q=80&w=1827&auto=format&fit=crop",
        type: OrderType.dineIn,
        items: [
          OrderItem(name: "Grilled Ribs", quantity: 1, price: 64.00),
          OrderItem(name: "Red Wine", quantity: 2, price: 60.00),
        ],
      ),
      OrderModel(
        id: "4",
        orderNumber: "#ORD-4810",
        date: DateTime(2023, 10, 15, 12, 00),
        status: OrderStatus.delivered,
        subtotal: 21.50,
        tax: 1.83,
        serviceCharge: 2.15,
        advancePayment: 0.00,
        totalAmount: 25.48,
        restaurantName: "Aura Burger",
        restaurantBranch: "Main Mall Branch",
        restaurantAddress: "Mall Level 2, Central Plaza, NY 10001",
        restaurantPhone: "+1 (555) 654-3210",
        thumbnail: "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=2070&auto=format&fit=crop",
        type: OrderType.delivery,
        items: [
          OrderItem(name: "Aura Burger", quantity: 1, price: 16.50),
          OrderItem(name: "Iced Tea", quantity: 1, price: 5.00),
        ],
      ),
    ];
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }

  List<OrderModel> get filteredOrders {
    List<OrderModel> results = allOrders;

    // Filter by Search
    if (searchQuery.value.isNotEmpty) {
      results = results.where((o) => o.orderNumber.toLowerCase().contains(searchQuery.value.toLowerCase()) || o.restaurantName.toLowerCase().contains(searchQuery.value.toLowerCase())).toList();
    }

    // Filter by Type
    if (selectedFilter.value == "DINE-IN") {
      results = results.where((o) => o.type == OrderType.dineIn).toList();
    } else if (selectedFilter.value == "DELIVERY") {
      results = results.where((o) => o.type == OrderType.delivery).toList();
    }

    return results;
  }
}
