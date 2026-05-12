enum FoodType { veg, nonVeg, vegan }

class MenuItem {
  final int id;
  final String name;
  final String description;
  final double price;
  final double? oldPrice;
  final String image;
  final FoodType type;
  final String category;
  final bool isBestseller;
  final List<String> tags;
  final bool isPreOrder;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.oldPrice,
    required this.image,
    required this.type,
    required this.category,
    this.isBestseller = false,
    this.tags = const [],
    this.isPreOrder = false,
  });
}
