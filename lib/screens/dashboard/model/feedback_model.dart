class FeedbackModel {
  final int id;
  final String restaurantName;
  final double rating;
  final String date;
  final String? imageUrl;
  final String reviewText;
  final String? managerResponse;
  final bool isLocked;

  FeedbackModel({
    required this.id,
    required this.restaurantName,
    required this.rating,
    required this.date,
    this.imageUrl,
    required this.reviewText,
    this.managerResponse,
    this.isLocked = false,
  });
}
