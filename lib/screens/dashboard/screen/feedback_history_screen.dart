import 'package:aura_pos/components/aura_app_bar.dart';
import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/screens/dashboard/controller/feedback_controller.dart';
import 'package:aura_pos/screens/dashboard/model/feedback_model.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeedbackHistoryScreen extends GetView<FeedbackController> {
  const FeedbackHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AuraAppBar(
        title: "My Feedback History",
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1E293B)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _buildStatCard("TOTAL REVIEWS", controller.totalReviews, "+2%", true)),
                const SizedBox(width: 16),
                Expanded(child: _buildStatCard("AVG RATING", controller.avgRating, "★", false)),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              "RECENT REVIEWS",
              style: TextStyle(color: Color(0xFF94A3B8), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            const SizedBox(height: 16),
            Obx(() => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.feedbacks.length,
                  itemBuilder: (context, index) {
                    return _buildReviewCard(context, controller.feedbacks[index], controller);
                  },
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, String badge, bool isPositive) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7F2),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: primaryColor)),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              const SizedBox(width: 8),
              if (badge == "★")
                const Icon(Icons.star, color: primaryColor, size: 20)
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(BuildContext context, FeedbackModel feedback, FeedbackController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  feedback.restaurantName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    Icons.star,
                    color: index < feedback.rating ? primaryColor : const Color(0xFFE2E8F0),
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            "Visited on ${feedback.date}",
            style: TextStyle(color: Colors.grey[400], fontSize: 12),
          ),
          const SizedBox(height: 16),
          if (feedback.imageUrl != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CustImageWidget(
                url: feedback.imageUrl!,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
          ],
          Text(
            feedback.reviewText,
            style: TextStyle(color: Colors.grey[600], fontSize: 14, height: 1.5),
          ),
          if (feedback.managerResponse != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7F2),
                borderRadius: BorderRadius.circular(16),
                border: const Border(left: BorderSide(color: primaryColor, width: 4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.reply, color: primaryColor, size: 14),
                      SizedBox(width: 8),
                      Text(
                        "MANAGER'S RESPONSE",
                        style: TextStyle(color: primaryColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    feedback.managerResponse!,
                    style: TextStyle(color: Colors.grey[700], fontSize: 13, height: 1.5, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (feedback.isLocked)
                Text(
                  "Review older than 30 days — locked",
                  style: TextStyle(color: Colors.grey[300], fontSize: 11, fontStyle: FontStyle.italic),
                )
              else ...[
                _actionButton(Icons.edit_outlined, "Edit", () {}),
                const SizedBox(width: 24),
                _actionButton(Icons.delete_outline, "Delete", () => controller.deleteFeedback(feedback.id)),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 18),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(color: primaryColor, fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
