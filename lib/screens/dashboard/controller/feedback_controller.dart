import 'package:get/get.dart';
import '../model/feedback_model.dart';

class FeedbackController extends GetxController {
  var feedbacks = <FeedbackModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load mockup data
    feedbacks.addAll([
      FeedbackModel(
        id: 1,
        restaurantName: "The Azure Grill – Downtown",
        rating: 5.0,
        date: "Oct 12, 2023",
        imageUrl: "https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?q=80&w=1000&auto=format&fit=crop",
        reviewText: "The seasonal menu was exquisite, and the service was impeccable. A truly high-end dining experience that I would highly recommend.",
        managerResponse: "Thank you so much for your kind words! We're thrilled you enjoyed the new seasonal selections. Looking forward to welcoming you back soon.",
        isLocked: false,
      ),
      FeedbackModel(
        id: 2,
        restaurantName: "Celestial Heights Skybar",
        rating: 4.0,
        date: "Sep 28, 2023",
        reviewText: "Great views and ambiance. The cocktails were inventive, though the wait time was a bit longer than expected for a Thursday night.",
        isLocked: false,
      ),
      FeedbackModel(
        id: 3,
        restaurantName: "The Velvet Lounge",
        rating: 5.0,
        date: "Aug 15, 2023",
        reviewText: "Perfect evening, nothing more to say.",
        isLocked: true,
      ),
    ]);
  }

  String get totalReviews => feedbacks.length.toString();

  String get avgRating {
    if (feedbacks.isEmpty) return "0.0";
    double sum = feedbacks.fold(0, (prev, element) => prev + element.rating);
    return (sum / feedbacks.length).toStringAsFixed(1);
  }

  void deleteFeedback(int id) {
    feedbacks.removeWhere((element) => element.id == id);
  }
}
