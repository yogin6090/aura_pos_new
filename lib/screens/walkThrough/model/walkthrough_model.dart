class WalkthroughModel {
  final String title;
  final String? description;
  final String image;
  final List<String> features;

  WalkthroughModel({
    required this.title,
    this.description,
    required this.image,
    required this.features,
  });
}
