class Restaurant {
  final String id;
  final String name;
  final String image;
  final String cuisine;
  final String location;
  final double rating;
  final double distance;
  final String priceLevel;
  final bool isOpen;
  final int availableTables;
  final bool isFavorite;

  Restaurant({
    required this.id,
    required this.name,
    required this.image,
    required this.cuisine,
    required this.location,
    required this.rating,
    required this.distance,
    required this.priceLevel,
    required this.isOpen,
    required this.availableTables,
    this.isFavorite = false,
  });
}
