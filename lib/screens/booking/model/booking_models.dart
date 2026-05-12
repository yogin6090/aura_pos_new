class Floor {
  final String name;
  final List<RestaurantTable> tables;

  Floor({required this.name, required this.tables});
}

class RestaurantTable {
  final String id;
  final String name;
  final int seats;
  final List<String>? features;
  bool isAvailable;

  RestaurantTable({
    required this.id,
    required this.name,
    required this.seats,
    this.features,
    this.isAvailable = true,
  });
}

class DecorationService {
  final String id;
  final String name;
  final double price;
  final String? icon;

  DecorationService({
    required this.id,
    required this.name,
    required this.price,
    this.icon,
  });
}
